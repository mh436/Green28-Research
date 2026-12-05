import Case04x06K16Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x06K16

theorem h2058 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p78 G) → (p164 G) → (¬p166 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2059 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p78 G) → (p166 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2060 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p78 G) → (p236 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2061 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p78 G) → (p166 G) → (¬p168 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2062 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p78 G) → (p168 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2063 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p78 G) → (p237 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2064 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p78 G) → (p168 G) → (¬p170 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2065 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p78 G) → (p170 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2066 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p78 G) → (p238 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2067 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p78 G) → (p170 G) → (¬p172 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2068 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p78 G) → (p172 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2069 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p78 G) → (p239 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2070 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p78 G) → (p172 G) → (¬p174 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2071 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p78 G) → (p174 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2072 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p78 G) → (p240 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2073 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p78 G) → (p174 G) → (¬p176 G) → (p240 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2076 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p79 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2078 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p79 G) → (p178 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2081 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p79 G) → (p179 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2082 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p79 G) → (p237 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2084 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p79 G) → (p180 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2085 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p79 G) → (p238 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2087 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p79 G) → (p181 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2088 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p79 G) → (p239 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2090 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p79 G) → (p182 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2091 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p79 G) → (p240 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2092 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p79 G) → (p182 G) → (¬p183 G) → (p240 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2093 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p79 G) → (p183 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2095 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (¬p150 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2098 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (p241 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2099 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p80 G) → (p152 G) → (¬p154 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2101 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (p242 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2102 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p80 G) → (p154 G) → (¬p156 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2103 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (p156 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2104 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (p243 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2105 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p80 G) → (p156 G) → (¬p158 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2106 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (p158 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2107 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (p244 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2108 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p80 G) → (p158 G) → (¬p160 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2109 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (p160 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2110 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (p245 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2112 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (p162 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2113 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (p246 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2114 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p80 G) → (p162 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2115 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p80 G) → (p247 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2118 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p241 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2120 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p166 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2121 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p242 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2122 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p81 G) → (p166 G) → (¬p168 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2123 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p168 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2124 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p243 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2125 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p81 G) → (p168 G) → (¬p170 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2126 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p170 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2127 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p244 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2128 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p81 G) → (p170 G) → (¬p172 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2129 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p172 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2130 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p245 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2131 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p81 G) → (p172 G) → (¬p174 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2132 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p174 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2133 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p246 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2134 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p81 G) → (p174 G) → (¬p176 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2135 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p176 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2136 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p81 G) → (p247 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2137 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p81 G) → (p176 G) → (p247 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2140 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p82 G) → (p178 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2143 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p82 G) → (p179 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2145 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p82 G) → (p179 G) → (¬p180 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2146 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p82 G) → (p180 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2148 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p82 G) → (p180 G) → (¬p181 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2149 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p82 G) → (p181 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2150 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p82 G) → (p245 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2151 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p82 G) → (p181 G) → (¬p182 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2152 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p82 G) → (p182 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2153 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p82 G) → (p246 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2154 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p82 G) → (p182 G) → (¬p183 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2155 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p82 G) → (p183 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2156 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p82 G) → (p247 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2157 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p82 G) → (p183 G) → (¬p184 G) → (p247 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2158 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p82 G) → (p184 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2159 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (¬p164 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2162 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p248 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2164 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p168 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2165 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p249 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2167 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p170 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2168 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p250 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2170 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p172 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2171 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p251 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2173 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p174 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2174 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p252 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2175 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p83 G) → (p174 G) → (¬p176 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2176 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p176 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2177 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p253 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2178 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p83 G) → (p176 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2179 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p83 G) → (p254 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2184 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p84 G) → (p179 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2186 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p84 G) → (p179 G) → (¬p180 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2187 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p84 G) → (p180 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2188 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p84 G) → (p250 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2190 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p84 G) → (p181 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2191 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p84 G) → (p251 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2192 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p84 G) → (p181 G) → (¬p182 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2193 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p84 G) → (p182 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2194 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p84 G) → (p252 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2195 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p84 G) → (p182 G) → (¬p183 G) → (p252 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2196 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p84 G) → (p183 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2197 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p84 G) → (p253 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2198 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p84 G) → (p183 G) → (¬p184 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2199 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p84 G) → (p184 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2200 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p84 G) → (p254 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2201 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p84 G) → (p184 G) → (p254 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2205 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p85 G) → (p255 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2208 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p85 G) → (p256 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2211 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p85 G) → (p257 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2214 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p85 G) → (p258 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2217 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p85 G) → (p259 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2220 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p85 G) → (p260 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2221 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p85 G) → (p184 G) → (p260 G) → (¬p261 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2222 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p85 G) → (p261 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2223 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p86 G) → (¬p192 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2226 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p86 G) → (p192 G) → (¬p193 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2229 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p86 G) → (p193 G) → (¬p194 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2232 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p86 G) → (p194 G) → (¬p195 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2235 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p86 G) → (p195 G) → (¬p196 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2238 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p86 G) → (p196 G) → (¬p197 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2241 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p86 G) → (p197 G) → (¬p198 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2244 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p86 G) → (p198 G) → (p233 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=1) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2249 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p87 G) → (p199 G) → (¬p200 G) → (p228 G) → (¬p229 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2252 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p87 G) → (p200 G) → (¬p201 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2255 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p87 G) → (p201 G) → (¬p202 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2258 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p87 G) → (p202 G) → (¬p203 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2261 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p87 G) → (p203 G) → (¬p204 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2264 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p87 G) → (p204 G) → (¬p205 G) → (p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2271 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p88 G) → (p206 G) → (¬p207 G) → (p229 G) → (¬p230 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2277 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p88 G) → (p208 G) → (¬p209 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2280 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p88 G) → (p209 G) → (¬p210 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2283 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p88 G) → (p210 G) → (¬p211 G) → (p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2301 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p89 G) → (p216 G) → (¬p217 G) → (p233 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2325 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p234 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2326 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p91 G) → (p199 G) → (¬p200 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2327 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p200 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2328 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p235 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2329 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p91 G) → (p200 G) → (¬p201 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2330 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p201 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2331 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p236 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2332 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p91 G) → (p201 G) → (¬p202 G) → (p236 G) → (¬p237 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2333 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p202 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2334 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p237 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2335 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p91 G) → (p202 G) → (¬p203 G) → (p237 G) → (¬p238 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2336 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p203 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2337 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p238 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2338 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p91 G) → (p203 G) → (¬p204 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2339 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p204 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2340 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p239 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2341 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p91 G) → (p204 G) → (¬p205 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2342 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p205 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2343 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p91 G) → (p240 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2344 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p91 G) → (p205 G) → (p240 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=2) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2345 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (¬p234 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2347 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p206 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2349 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p92 G) → (p206 G) → (¬p207 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2350 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p207 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2351 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p236 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2353 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p208 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2354 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p237 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2356 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p209 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2357 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p238 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2358 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p92 G) → (p209 G) → (¬p210 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2359 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p210 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2360 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p239 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2361 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p92 G) → (p210 G) → (¬p211 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2362 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p211 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2363 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p240 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2364 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p92 G) → (p211 G) → (¬p212 G) → (p240 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2365 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p92 G) → (p212 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2367 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (¬p235 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2369 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (p213 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2372 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (p214 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2373 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (p237 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2375 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (p215 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2376 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (p238 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2378 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (p216 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2379 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (p239 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2381 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (p217 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2382 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (p240 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2384 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (p218 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2385 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p93 G) → (p219 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2390 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p94 G) → (p220 G) → (¬p237 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2393 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p94 G) → (p221 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2396 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p94 G) → (p222 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2399 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p94 G) → (p223 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2402 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p94 G) → (p224 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=3) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2403 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p94 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2404 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p94 G) → (p226 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2407 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p241 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2409 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p207 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2410 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p242 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2411 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p95 G) → (p207 G) → (¬p208 G) → (p242 G) → (¬p243 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2412 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p208 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2413 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p243 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2414 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p95 G) → (p208 G) → (¬p209 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2415 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p209 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2416 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p244 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2417 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p95 G) → (p209 G) → (¬p210 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2418 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p210 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2419 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p245 G) → (¬p210 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2420 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p95 G) → (p210 G) → (¬p211 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2421 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p211 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2422 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p246 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2423 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p95 G) → (p211 G) → (¬p212 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2424 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p212 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2425 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p95 G) → (p247 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2426 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p95 G) → (p212 G) → (p247 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=2) (j:=3) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2429 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p213 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2432 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p214 G) → (¬p243 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2433 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p243 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2434 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p96 G) → (p214 G) → (¬p215 G) → (p243 G) → (¬p244 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2435 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p215 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2436 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p244 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2437 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p96 G) → (p215 G) → (¬p216 G) → (p244 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2438 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p216 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2439 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p245 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2441 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p217 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2442 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p246 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2443 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p96 G) → (p217 G) → (¬p218 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2444 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p218 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2445 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p247 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2446 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (¬p96 G) → (p218 G) → (¬p219 G) → (p247 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=2) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2447 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p96 G) → (p219 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2454 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p97 G) → (p221 G) → (¬p244 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2457 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p97 G) → (p222 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2460 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p97 G) → (p223 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2463 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p97 G) → (p224 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2466 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p97 G) → (p225 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2467 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p97 G) → (p226 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2470 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p98 G) → (p248 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2472 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p98 G) → (p214 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2473 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p98 G) → (p249 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2475 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p98 G) → (p215 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2476 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p98 G) → (p250 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2478 {s : Nat} (G : Grid 4 6 s) (cap : s≤16) :
    (p98 G) → (p216 G) → (¬p251 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

end Green28R16.Case04x06K16

