import Case03x08K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x08K17

theorem h2035 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p153 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2036 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p226 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2037 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p81 G) → (p153 G) → (¬p155 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2038 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p155 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2039 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p227 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2040 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p81 G) → (p155 G) → (¬p157 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2041 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p157 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2042 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p81 G) → (p228 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2043 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p81 G) → (p157 G) → (p228 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2044 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (¬p222 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2046 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p159 G) → (¬p223 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2047 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p223 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2048 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p82 G) → (p159 G) → (¬p161 G) → (p223 G) → (¬p224 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2049 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p161 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2050 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p224 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2051 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p82 G) → (p161 G) → (¬p163 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2052 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p163 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2053 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p225 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2054 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p82 G) → (p163 G) → (¬p165 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2055 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p165 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2056 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p226 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2057 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p82 G) → (p165 G) → (¬p167 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2058 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p167 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2059 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p227 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2060 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p82 G) → (p167 G) → (¬p169 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2061 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p169 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2062 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p228 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2063 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p82 G) → (p169 G) → (¬p171 G) → (p228 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2064 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p82 G) → (p171 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2068 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p83 G) → (p173 G) → (¬p224 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2070 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p83 G) → (p173 G) → (¬p175 G) → (p224 G) → (¬p225 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2071 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p83 G) → (p175 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2073 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p83 G) → (p175 G) → (¬p177 G) → (p225 G) → (¬p226 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2074 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p83 G) → (p177 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2075 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p83 G) → (p226 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2076 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p83 G) → (p177 G) → (¬p179 G) → (p226 G) → (¬p227 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2077 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p83 G) → (p179 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2079 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p83 G) → (p179 G) → (¬p181 G) → (p227 G) → (¬p228 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2080 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p83 G) → (p181 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2081 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p83 G) → (p228 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2082 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p83 G) → (p181 G) → (¬p183 G) → (p228 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2083 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p83 G) → (p183 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2087 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p84 G) → (¬p224 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2089 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p84 G) → (p187 G) → (¬p225 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2090 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p84 G) → (p225 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2092 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p84 G) → (p189 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2095 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p84 G) → (p191 G) → (¬p227 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2098 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p84 G) → (p193 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2100 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p84 G) → (p193 G) → (¬p195 G) → (p228 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2101 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p84 G) → (p195 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2107 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p85 G) → (¬p225 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2109 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p85 G) → (p201 G) → (¬p226 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2115 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p85 G) → (p203 G) → (¬p228 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2118 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p85 G) → (p204 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2119 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p85 G) → (p205 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2124 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p229 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2126 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p161 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2127 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p230 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2128 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p86 G) → (p161 G) → (¬p163 G) → (p230 G) → (¬p231 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2129 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p163 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2130 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p231 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2131 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p86 G) → (p163 G) → (¬p165 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2132 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p165 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2133 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p232 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2134 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p86 G) → (p165 G) → (¬p167 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2135 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p167 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2136 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p233 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2137 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p86 G) → (p167 G) → (¬p169 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2138 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p169 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2139 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p234 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2140 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p86 G) → (p169 G) → (¬p171 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2141 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p171 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2142 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p86 G) → (p235 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2143 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p86 G) → (p171 G) → (p235 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2144 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (¬p229 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2146 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p173 G) → (¬p230 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2149 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p175 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2150 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p231 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2151 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p87 G) → (p175 G) → (¬p177 G) → (p231 G) → (¬p232 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2152 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p177 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2153 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p232 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2154 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p87 G) → (p177 G) → (¬p179 G) → (p232 G) → (¬p233 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2155 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p179 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2156 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p233 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2157 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p87 G) → (p179 G) → (¬p181 G) → (p233 G) → (¬p234 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2158 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p181 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2159 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p234 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2160 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p87 G) → (p181 G) → (¬p183 G) → (p234 G) → (¬p235 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2161 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p183 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2162 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p235 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2163 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p87 G) → (p183 G) → (¬p185 G) → (p235 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2164 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p87 G) → (p185 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2168 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p88 G) → (p187 G) → (¬p231 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2171 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p88 G) → (p189 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2174 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p88 G) → (p191 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2177 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p88 G) → (p193 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2180 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p88 G) → (p195 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2181 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p88 G) → (p235 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2183 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p88 G) → (p197 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2184 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p88 G) → (p199 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2189 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p89 G) → (p201 G) → (¬p232 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2192 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p89 G) → (p202 G) → (¬p233 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2195 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p89 G) → (p203 G) → (¬p234 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2198 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p89 G) → (p204 G) → (¬p235 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2201 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p89 G) → (p205 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2202 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p89 G) → (p206 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2203 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p89 G) → (p207 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=3) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2209 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p90 G) → (p237 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2211 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p90 G) → (p177 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2212 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p90 G) → (p238 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2213 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p90 G) → (p177 G) → (¬p179 G) → (p238 G) → (¬p239 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2214 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p90 G) → (p179 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2215 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p90 G) → (p239 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2216 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p90 G) → (p179 G) → (¬p181 G) → (p239 G) → (¬p240 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2217 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p90 G) → (p181 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2218 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p90 G) → (p240 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2219 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p90 G) → (p181 G) → (¬p183 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2220 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p90 G) → (p183 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2221 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p90 G) → (p241 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2222 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p90 G) → (p183 G) → (¬p185 G) → (p241 G) → (¬p242 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2223 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p90 G) → (p185 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2224 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p90 G) → (p242 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2225 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p90 G) → (p185 G) → (p242 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=5) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2231 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p91 G) → (p189 G) → (¬p238 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2234 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p91 G) → (p191 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2237 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p91 G) → (p193 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2238 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p91 G) → (p240 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2239 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p91 G) → (p193 G) → (¬p195 G) → (p240 G) → (¬p241 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2240 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p91 G) → (p195 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2241 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p91 G) → (p241 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2243 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p91 G) → (p197 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2244 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p91 G) → (p242 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2245 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p91 G) → (p197 G) → (¬p199 G) → (p242 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2246 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p91 G) → (p199 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2253 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p92 G) → (p202 G) → (¬p239 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2256 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p92 G) → (p203 G) → (¬p240 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2259 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p92 G) → (p204 G) → (¬p241 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2262 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p92 G) → (p205 G) → (¬p242 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2265 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p92 G) → (p206 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0 v1 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2266 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p92 G) → (p207 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=4) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2269 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p243 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2272 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p244 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2274 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p191 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2275 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p245 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2276 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p93 G) → (p191 G) → (¬p193 G) → (p245 G) → (¬p246 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2277 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p193 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2278 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p246 G) → (¬p193 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2280 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p195 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2281 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p247 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2283 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p197 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2284 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p248 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2285 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p93 G) → (p197 G) → (¬p199 G) → (p248 G) → (¬p249 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2286 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p199 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2287 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p93 G) → (p249 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2288 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p93 G) → (p199 G) → (p249 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=6) (k:=2) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2297 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p94 G) → (p203 G) → (¬p246 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2298 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p94 G) → (p246 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2300 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p94 G) → (p204 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h2301 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p94 G) → (p247 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2303 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p94 G) → (p205 G) → (¬p248 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0 v1 v2

theorem h2304 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p94 G) → (p248 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2306 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p94 G) → (p206 G) → (¬p249 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0 v1 v2

theorem h2307 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p94 G) → (p249 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2308 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p94 G) → (p206 G) → (¬p207 G) → (p249 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2309 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p94 G) → (p207 G) → False :=
  fun v0 v1 => equal_level (n:=15) G v0 v1 (level_hi (i:=2) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h2312 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p95 G) → (p250 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2315 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p95 G) → (p251 G) → (¬p202 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2318 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p95 G) → (p252 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2321 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p95 G) → (p253 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2324 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p95 G) → (p254 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h2327 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p95 G) → (p255 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=14) G v0.symm v1 v2

theorem h2330 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p95 G) → (p256 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=15) G v0.symm v1 v2

theorem h2331 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p95 G) → (p207 G) → (p256 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=7) (k:=2) (l:=6) (n:=15) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=7) (n:=16) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=6) (n:=16) G cap (by decide) (by decide) (by decide))

theorem h2332 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 1)) → (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_4 := G.yStrict (i:=1) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2333 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2334 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2335 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 1)) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h2336 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 1)) → (G.x 1 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_5 := G.yStrict (i:=2) (j:=5) (by decide) (by decide)
  omega

theorem h2337 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h2338 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2339 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 0 + G.y 6 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2340 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2341 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2342 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 7 = G.x 2 + G.y 4)) → (G.x 1 + G.y 7 = G.x 2 + G.y 6) → (G.x 0 + G.y 6 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  have y6_7 := G.yStrict (i:=6) (j:=7) (by decide) (by decide)
  omega

theorem h2343 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h2344 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2345 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 3)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2346 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2347 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 5 = G.x 2 + G.y 3)) → (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4 v5
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2348 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2349 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2350 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2351 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2352 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2353 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 1)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2354 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 2)) → (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2355 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2356 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2357 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2358 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 5 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2359 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2360 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2361 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2362 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 5) → (G.x 0 + G.y 6 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2363 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2364 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2365 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 2 = G.x 2 + G.y 0)) → (G.x 0 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2366 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2367 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2368 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 1 = G.x 2 + G.y 0)) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h2369 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 1)) → (G.x 1 + G.y 3 = G.x 2 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  omega

theorem h2370 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2371 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2372 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2373 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 2 + G.y 1) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h2374 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 2 + G.y 1) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_4 := G.yStrict (i:=2) (j:=4) (by decide) (by decide)
  have y4_6 := G.yStrict (i:=4) (j:=6) (by decide) (by decide)
  omega

theorem h2375 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2376 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2377 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2378 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 5 = G.x 2 + G.y 3) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2379 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 4) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3 v4
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2380 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 0 + G.y 6 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → False := by
  intro v0 v1 v2
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2381 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 3 = G.x 2 + G.y 0)) → (G.x 1 + G.y 4 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 1 = G.x 1 + G.y 0) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y0_1 := G.yStrict (i:=0) (j:=1) (by decide) (by decide)
  have y1_3 := G.yStrict (i:=1) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2382 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 6 = G.x 2 + G.y 3) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 6 = G.x 1 + G.y 5) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  have y5_6 := G.yStrict (i:=5) (j:=6) (by decide) (by decide)
  omega

theorem h2383 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 5 = G.x 2 + G.y 4) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 3 = G.x 1 + G.y 2) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  have y4_5 := G.yStrict (i:=4) (j:=5) (by decide) (by decide)
  omega

theorem h2384 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 0 + G.y 4 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

theorem h2385 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬ (G.x 1 + G.y 5 = G.x 2 + G.y 3)) → (G.x 1 + G.y 2 = G.x 2 + G.y 1) → (G.x 0 + G.y 5 = G.x 1 + G.y 3) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_5 := G.yStrict (i:=3) (j:=5) (by decide) (by decide)
  omega

theorem h2386 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (G.x 1 + G.y 4 = G.x 2 + G.y 2) → (G.x 1 + G.y 3 = G.x 2 + G.y 1) → (G.x 0 + G.y 4 = G.x 1 + G.y 2) → (G.x 0 + G.y 2 = G.x 1 + G.y 1) → False := by
  intro v0 v1 v2 v3
  have x0_1 := G.xStrict (i:=0) (j:=1) (by decide) (by decide)
  have x1_2 := G.xStrict (i:=1) (j:=2) (by decide) (by decide)
  have y1_2 := G.yStrict (i:=1) (j:=2) (by decide) (by decide)
  have y2_3 := G.yStrict (i:=2) (j:=3) (by decide) (by decide)
  have y3_4 := G.yStrict (i:=3) (j:=4) (by decide) (by decide)
  omega

end Green28R16.Case03x08K17

