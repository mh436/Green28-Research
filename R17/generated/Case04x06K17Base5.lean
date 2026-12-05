import Case04x06K17Base4

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x06K17

theorem h2065 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p67 G) → (p192 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2068 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p67 G) → (p193 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2071 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p67 G) → (p194 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2072 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p67 G) → (p220 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2073 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p67 G) → (p194 G) → (¬p195 G) → (p220 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2074 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p67 G) → (p195 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2075 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p67 G) → (p196 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2077 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p173 G) → (¬p221 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2078 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p221 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2079 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p68 G) → (p173 G) → (¬p175 G) → (p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2080 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p175 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2081 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p222 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2082 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p68 G) → (p175 G) → (¬p177 G) → (p222 G) → (¬p223 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2083 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p177 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2084 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p223 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2085 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p68 G) → (p177 G) → (¬p179 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2086 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p179 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2087 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p224 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2088 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p68 G) → (p179 G) → (¬p181 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2089 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p181 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2090 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p225 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2091 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p68 G) → (p181 G) → (¬p183 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2092 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p183 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2093 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p226 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2094 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p68 G) → (p183 G) → (¬p185 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2095 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p185 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2096 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p227 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2097 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p68 G) → (p185 G) → (¬p187 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2098 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p187 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2099 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p68 G) → (p228 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2100 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p68 G) → (p187 G) → (p228 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2103 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p189 G) → (¬p222 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2106 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p190 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2107 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p223 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2109 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p191 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2110 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p224 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2111 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p69 G) → (p191 G) → (¬p192 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2112 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p192 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2113 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p225 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2115 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p193 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2116 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p226 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2117 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p69 G) → (p193 G) → (¬p194 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2118 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p194 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2119 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p227 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2120 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p69 G) → (p194 G) → (¬p195 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2121 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p195 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2122 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p228 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2123 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p69 G) → (p195 G) → (¬p196 G) → (p228 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2124 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p69 G) → (p196 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2129 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p190 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2130 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p230 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2131 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p70 G) → (p190 G) → (¬p191 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2132 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p191 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2133 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p231 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2134 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p70 G) → (p191 G) → (¬p192 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2135 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p192 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2136 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p232 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2137 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p70 G) → (p192 G) → (¬p193 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2138 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p193 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2139 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p233 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2140 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p70 G) → (p193 G) → (¬p194 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2141 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p194 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2142 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p234 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2143 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p70 G) → (p194 G) → (¬p195 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2144 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p195 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2145 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p235 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2146 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p70 G) → (p195 G) → (¬p196 G) → (p235 G) → (¬p236 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2147 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p196 G) → (¬p236 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2148 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p70 G) → (p236 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2149 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p70 G) → (p196 G) → (p236 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2151 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p71 G) → (p125 G) → (¬p127 G) → (¬p245 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v3

theorem h2154 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p71 G) → (p127 G) → (¬p129 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2157 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p71 G) → (p129 G) → (¬p131 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2160 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p71 G) → (p131 G) → (¬p133 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2174 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p72 G) → (¬p141 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=3) (j:=0) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2177 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p72 G) → (p141 G) → (¬p143 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2183 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p72 G) → (p145 G) → (¬p147 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2186 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p72 G) → (p147 G) → (¬p149 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2189 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p72 G) → (p149 G) → (¬p151 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2192 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p72 G) → (p151 G) → (¬p153 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2203 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p73 G) → (p157 G) → (¬p159 G) → (p246 G) → (¬p247 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2206 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p73 G) → (p159 G) → (¬p161 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2209 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p73 G) → (p161 G) → (¬p163 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2212 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p73 G) → (p163 G) → (¬p165 G) → (p249 G) → (¬p250 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2215 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p73 G) → (p165 G) → (¬p167 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2218 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p73 G) → (p167 G) → (¬p169 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2221 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p73 G) → (p169 G) → (¬p171 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2228 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p74 G) → (p173 G) → (¬p175 G) → (p247 G) → (¬p248 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2231 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p74 G) → (p175 G) → (¬p177 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2237 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p74 G) → (p179 G) → (¬p181 G) → (p250 G) → (¬p251 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2240 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p74 G) → (p181 G) → (¬p183 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2243 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p74 G) → (p183 G) → (¬p185 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2261 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p75 G) → (p192 G) → (¬p193 G) → (p251 G) → (¬p252 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2264 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p75 G) → (p193 G) → (¬p194 G) → (p252 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=0) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2268 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (¬p141 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2269 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p76 G) → (p141 G) → (¬p143 G) → (¬p253 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h2271 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p253 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2272 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p76 G) → (p143 G) → (¬p145 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2274 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p254 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2275 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p76 G) → (p145 G) → (¬p147 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2276 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p147 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2277 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p255 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2278 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p76 G) → (p147 G) → (¬p149 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2279 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p149 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2280 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p256 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2281 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p76 G) → (p149 G) → (¬p151 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2282 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p151 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2283 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p257 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2284 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p76 G) → (p151 G) → (¬p153 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2285 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p153 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2286 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p258 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2287 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p76 G) → (p153 G) → (¬p155 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2288 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p155 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2289 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p259 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2290 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p76 G) → (p155 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2291 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p76 G) → (p260 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2293 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p157 G) → (¬p253 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2294 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p253 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2295 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p77 G) → (p157 G) → (¬p159 G) → (p253 G) → (¬p254 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2296 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p159 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2297 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p254 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2298 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p77 G) → (p159 G) → (¬p161 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2299 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p161 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2300 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p255 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2301 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p77 G) → (p161 G) → (¬p163 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2302 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p163 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2303 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p256 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2304 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p77 G) → (p163 G) → (¬p165 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2305 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p165 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2306 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p257 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2307 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p77 G) → (p165 G) → (¬p167 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2308 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p167 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2309 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p258 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2310 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p77 G) → (p167 G) → (¬p169 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2311 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p169 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2312 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p259 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2313 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p77 G) → (p169 G) → (¬p171 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2314 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p171 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2315 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p77 G) → (p260 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2319 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p173 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2321 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p78 G) → (p173 G) → (¬p175 G) → (p254 G) → (¬p255 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2322 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p175 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2324 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p78 G) → (p175 G) → (¬p177 G) → (p255 G) → (¬p256 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2325 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p177 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2326 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p256 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2327 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p78 G) → (p177 G) → (¬p179 G) → (p256 G) → (¬p257 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2328 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p179 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2329 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p257 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2330 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p78 G) → (p179 G) → (¬p181 G) → (p257 G) → (¬p258 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2331 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p181 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2332 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p258 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2333 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p78 G) → (p181 G) → (¬p183 G) → (p258 G) → (¬p259 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2334 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p183 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2335 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p259 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2336 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p78 G) → (p183 G) → (¬p185 G) → (p259 G) → (¬p260 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2337 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p185 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2338 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p260 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2339 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p78 G) → (p185 G) → (¬p187 G) → (p260 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2340 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p78 G) → (p187 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2344 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p79 G) → (p189 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2347 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p79 G) → (p190 G) → (¬p256 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2350 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p79 G) → (p191 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2353 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p79 G) → (p192 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2354 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p79 G) → (p258 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2356 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p79 G) → (p193 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2357 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p79 G) → (p259 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2359 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p79 G) → (p194 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2360 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p79 G) → (p260 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2361 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p79 G) → (p194 G) → (¬p195 G) → (p260 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=1) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2362 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p79 G) → (p195 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=3) (j:=1) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2363 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p79 G) → (p196 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=1) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2364 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (¬p157 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2367 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p261 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2370 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p262 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2371 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p80 G) → (p161 G) → (¬p163 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2372 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p163 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2373 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p263 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2375 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p165 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2376 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p264 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2377 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p80 G) → (p165 G) → (¬p167 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2378 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p167 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2379 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p265 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2380 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p80 G) → (p167 G) → (¬p169 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2381 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p169 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2382 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p266 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2384 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p171 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2385 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p267 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2386 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p80 G) → (p171 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2387 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p80 G) → (p268 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2389 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p173 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2390 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p261 G) → (¬p173 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2392 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p175 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2393 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p262 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2394 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p81 G) → (p175 G) → (¬p177 G) → (p262 G) → (¬p263 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2395 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p177 G) → (¬p263 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2396 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p263 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2397 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p81 G) → (p177 G) → (¬p179 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2398 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p179 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2399 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p264 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2400 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p81 G) → (p179 G) → (¬p181 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2401 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p181 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2402 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p265 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2403 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p81 G) → (p181 G) → (¬p183 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2404 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p183 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2405 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p266 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2406 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p81 G) → (p183 G) → (¬p185 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2407 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p185 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2408 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p267 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2409 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p81 G) → (p185 G) → (¬p187 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2410 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p187 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2411 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p81 G) → (p268 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2412 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p81 G) → (p187 G) → (p268 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=3) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2415 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p189 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2419 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p263 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2420 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p82 G) → (p190 G) → (¬p191 G) → (p263 G) → (¬p264 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2421 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p191 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2422 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p264 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2423 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p82 G) → (p191 G) → (¬p192 G) → (p264 G) → (¬p265 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2424 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p192 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2426 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p82 G) → (p192 G) → (¬p193 G) → (p265 G) → (¬p266 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2427 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p193 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2428 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p266 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2429 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p82 G) → (p193 G) → (¬p194 G) → (p266 G) → (¬p267 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2430 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p194 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2431 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p267 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2432 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p82 G) → (p194 G) → (¬p195 G) → (p267 G) → (¬p268 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2433 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p195 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2434 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p268 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2435 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (¬p82 G) → (p195 G) → (¬p196 G) → (p268 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=3) (l:=2) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2436 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p82 G) → (p196 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=3) (j:=2) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2437 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (¬p173 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=3) (j:=3) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2440 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p269 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2442 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p177 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2443 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p270 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2445 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p179 G) → (¬p271 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2446 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p271 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2448 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p181 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2449 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p272 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2451 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p183 G) → (¬p273 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2452 {s : Nat} (G : Grid 4 6 s) (cap : s≤17) :
    (p83 G) → (p273 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

end Green28R16.Case04x06K17

