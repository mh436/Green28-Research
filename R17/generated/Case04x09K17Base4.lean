import Case04x09K17Base3

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case04x09K17

theorem h2054 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p89 G) → (p270 G) → (¬p272 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2061 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p90 G) → (¬p276 G) → (p366 G) → (¬p367 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2064 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p90 G) → (p276 G) → (¬p278 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2067 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p90 G) → (p278 G) → (¬p280 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2070 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p90 G) → (p280 G) → (¬p282 G) → (p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2076 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p91 G) → (¬p286 G) → (p367 G) → (¬p368 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2079 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p91 G) → (p286 G) → (¬p288 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2090 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p92 G) → (¬p296 G) → (p368 G) → (¬p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2093 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p92 G) → (p296 G) → (¬p298 G) → (p369 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2103 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p93 G) → (¬p306 G) → (p369 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=8) (n:=8) G (by decide) (by decide) (by decide)) v1 v2 (level_hi (i:=3) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2109 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p94 G) → (¬p246 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=3) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2110 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p94 G) → (¬p248 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2113 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p94 G) → (p370 G) → (¬p250 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2116 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p94 G) → (p371 G) → (¬p252 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2119 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p94 G) → (p372 G) → (¬p254 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2123 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p95 G) → (¬p256 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=3) (j:=1) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2126 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p95 G) → (p370 G) → (¬p258 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2127 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p95 G) → (p258 G) → (¬p260 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2128 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p95 G) → (p260 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2129 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p95 G) → (p371 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2130 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p95 G) → (p260 G) → (¬p262 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2135 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p95 G) → (p373 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2140 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p96 G) → (p370 G) → (¬p266 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2141 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p96 G) → (p266 G) → (¬p268 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2142 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p96 G) → (p268 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2143 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p96 G) → (p371 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2144 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p96 G) → (p268 G) → (¬p270 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2145 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p96 G) → (p270 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2146 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p96 G) → (p372 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2147 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p96 G) → (p270 G) → (¬p272 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2149 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p96 G) → (p373 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2155 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p97 G) → (¬p276 G) → (p370 G) → (¬p371 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2156 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p97 G) → (p276 G) → (¬p371 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2157 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p97 G) → (p371 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2158 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p97 G) → (p276 G) → (¬p278 G) → (p371 G) → (¬p372 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2159 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p97 G) → (p278 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2160 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p97 G) → (p372 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2161 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p97 G) → (p278 G) → (¬p280 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2162 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p97 G) → (p280 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2163 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p97 G) → (p373 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2164 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p97 G) → (p280 G) → (¬p282 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2169 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p98 G) → (¬p370 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2170 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p98 G) → (¬p371 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2172 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p98 G) → (p286 G) → (¬p372 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2173 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p98 G) → (p372 G) → (¬p286 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2174 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p98 G) → (p286 G) → (¬p288 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2175 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p98 G) → (p288 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2176 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p98 G) → (p373 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2177 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p98 G) → (p288 G) → (¬p290 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2178 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p98 G) → (p290 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2181 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p98 G) → (p292 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2184 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p99 G) → (¬p371 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=7) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2186 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p99 G) → (¬p296 G) → (p372 G) → (¬p373 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=7) (n:=7) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2187 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p99 G) → (p296 G) → (¬p373 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2189 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p99 G) → (p296 G) → (¬p298 G) → (p373 G) → (¬p374 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2190 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p99 G) → (p298 G) → (¬p374 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2193 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p99 G) → (p300 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2203 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p100 G) → (p306 G) → (¬p308 G) → (p374 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2209 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p101 G) → (¬p258 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=3) (j:=2) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2212 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p101 G) → (p375 G) → (¬p260 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2215 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p101 G) → (p376 G) → (¬p262 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2218 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p101 G) → (p377 G) → (¬p264 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2221 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p101 G) → (p379 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2225 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p102 G) → (p375 G) → (¬p268 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2228 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p102 G) → (p376 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2229 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p102 G) → (p270 G) → (¬p272 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2231 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p102 G) → (p377 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2234 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p102 G) → (p378 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2236 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p102 G) → (p379 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2239 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p103 G) → (p375 G) → (¬p276 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2242 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p103 G) → (p376 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2243 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p103 G) → (p278 G) → (¬p280 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2245 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p103 G) → (p377 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2246 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p103 G) → (p280 G) → (¬p282 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2248 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p103 G) → (p378 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2249 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p103 G) → (p282 G) → (¬p284 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2251 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p103 G) → (p379 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2257 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p104 G) → (p286 G) → (¬p288 G) → (p376 G) → (¬p377 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2259 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p104 G) → (p377 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2260 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p104 G) → (p288 G) → (¬p290 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2262 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p104 G) → (p378 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2263 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p104 G) → (p290 G) → (¬p292 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2265 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p104 G) → (p379 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2271 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p105 G) → (p296 G) → (¬p377 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2273 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p105 G) → (p296 G) → (¬p298 G) → (p377 G) → (¬p378 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2274 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p105 G) → (p298 G) → (¬p378 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2276 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p105 G) → (p298 G) → (¬p300 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2277 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p105 G) → (p300 G) → (¬p379 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2278 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p105 G) → (p379 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2288 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p106 G) → (p306 G) → (¬p308 G) → (p378 G) → (¬p379 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2291 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p106 G) → (p308 G) → (¬p310 G) → (p379 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2299 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p107 G) → (p380 G) → (¬p270 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2302 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p107 G) → (p381 G) → (¬p272 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2305 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p107 G) → (p382 G) → (¬p274 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2307 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p107 G) → (p383 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2308 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p107 G) → (p384 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2312 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p108 G) → (p380 G) → (¬p278 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2315 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p108 G) → (p381 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2316 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p108 G) → (p280 G) → (¬p282 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2318 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p108 G) → (p382 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2321 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p108 G) → (p383 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2323 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p108 G) → (p384 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2329 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p109 G) → (p381 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2330 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p109 G) → (p288 G) → (¬p290 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2332 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p109 G) → (p382 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2333 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p109 G) → (p290 G) → (¬p292 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2335 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p109 G) → (p383 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2336 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p109 G) → (p292 G) → (¬p294 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2338 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p109 G) → (p384 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2344 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p110 G) → (p296 G) → (¬p298 G) → (p381 G) → (¬p382 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2345 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p110 G) → (p298 G) → (¬p382 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h2346 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p110 G) → (p382 G) → (¬p298 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2347 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p110 G) → (p298 G) → (¬p300 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2348 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p110 G) → (p300 G) → (¬p383 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h2349 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p110 G) → (p383 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2350 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p110 G) → (p300 G) → (¬p302 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2351 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p110 G) → (p302 G) → (¬p384 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h2352 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p110 G) → (p384 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2360 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p111 G) → (p306 G) → (¬p308 G) → (p382 G) → (¬p383 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2363 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p111 G) → (p308 G) → (¬p310 G) → (p383 G) → (¬p384 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2366 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p111 G) → (p310 G) → (¬p312 G) → (p384 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2373 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p112 G) → (p385 G) → (¬p280 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2376 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p112 G) → (p386 G) → (¬p282 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2379 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p112 G) → (p387 G) → (¬p284 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2381 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p112 G) → (p388 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h2382 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p112 G) → (p389 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2386 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p113 G) → (p385 G) → (¬p288 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h2389 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p113 G) → (p386 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2390 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p113 G) → (p290 G) → (¬p292 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2392 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p113 G) → (p387 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2393 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p113 G) → (p292 G) → (¬p294 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2395 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p113 G) → (p388 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2397 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p113 G) → (p389 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2404 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p114 G) → (p298 G) → (¬p300 G) → (p386 G) → (¬p387 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2406 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p114 G) → (p387 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2407 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p114 G) → (p300 G) → (¬p302 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2409 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p114 G) → (p388 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2410 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p114 G) → (p302 G) → (¬p304 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2412 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p114 G) → (p389 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2421 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p115 G) → (p308 G) → (¬p310 G) → (p387 G) → (¬p388 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2424 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p115 G) → (p310 G) → (¬p312 G) → (p388 G) → (¬p389 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2427 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p115 G) → (p312 G) → (¬p314 G) → (p389 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=3) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2433 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p116 G) → (p390 G) → (¬p290 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h2436 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p116 G) → (p391 G) → (¬p292 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2439 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p116 G) → (p392 G) → (¬p294 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2441 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p116 G) → (p393 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h2442 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p116 G) → (p394 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=6) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2449 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p117 G) → (p391 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2452 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p117 G) → (p392 G) → (¬p302 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h2453 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p117 G) → (p302 G) → (¬p304 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2455 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p117 G) → (p393 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2457 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p117 G) → (p394 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h2467 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p118 G) → (p310 G) → (¬p312 G) → (p392 G) → (¬p393 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2470 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p118 G) → (p312 G) → (¬p314 G) → (p393 G) → (¬p394 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2473 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p118 G) → (p314 G) → (p394 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=3) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2478 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p119 G) → (p395 G) → (¬p300 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h2484 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p119 G) → (p397 G) → (¬p304 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h2487 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p119 G) → (p399 G) → False :=
  fun v0 v1 => equal_level (n:=14) G v0.symm v1 (level_hi (i:=0) (j:=7) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h2498 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p120 G) → (p312 G) → (¬p314 G) → (p397 G) → (¬p398 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=6) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2501 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p120 G) → (p314 G) → (p398 G) → (¬p399 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=6) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2514 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p121 G) → (p314 G) → (p402 G) → (¬p403 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=8) (k:=3) (l:=7) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=8) (n:=14) G cap (by decide) (by decide) (by decide)) v2 v3

theorem h2517 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p122 G) → (¬p245 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h2518 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p122 G) → (p245 G) → (¬p320 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0 v1 v2

theorem h2519 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p122 G) → (p320 G) → (¬p245 G) → False :=
  fun v0 v1 v2 => equal_level (n:=3) G v0.symm v1 v2

theorem h2520 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p122 G) → (p245 G) → (¬p247 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2521 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p122 G) → (p247 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2522 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p122 G) → (p321 G) → (¬p247 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2533 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p123 G) → (¬p320 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2534 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p123 G) → (¬p255 G) → (p320 G) → (¬p321 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2535 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p123 G) → (p255 G) → (¬p321 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2536 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p123 G) → (p321 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2537 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p123 G) → (p255 G) → (¬p257 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2538 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p123 G) → (p257 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2548 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p124 G) → (¬p320 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2549 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p124 G) → (¬p321 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2550 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p124 G) → (¬p265 G) → (p321 G) → (¬p322 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2551 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p124 G) → (p265 G) → (¬p322 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2554 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p124 G) → (p267 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2557 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p124 G) → (p269 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2562 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p125 G) → (¬p320 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0 (level_lo (i:=1) (j:=4) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h2563 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p125 G) → (¬p321 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2564 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p125 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2566 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p125 G) → (p275 G) → (¬p323 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2569 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p125 G) → (p277 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2572 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p125 G) → (p279 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2576 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p126 G) → (¬p321 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2577 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p126 G) → (¬p322 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2578 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p126 G) → (¬p323 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2580 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p126 G) → (p285 G) → (¬p324 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2583 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p126 G) → (p287 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2584 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p126 G) → (p289 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=0) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2591 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p127 G) → (¬p324 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2593 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p127 G) → (p295 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 v1 (level_hi (i:=2) (j:=0) (n:=8) G cap (by decide) (by decide) (by decide))

theorem h2621 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p130 G) → (¬p255 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h2622 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p130 G) → (p255 G) → (¬p325 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h2623 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p130 G) → (p325 G) → (¬p255 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h2624 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p130 G) → (p255 G) → (¬p257 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2625 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p130 G) → (p257 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2626 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p130 G) → (p326 G) → (¬p257 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2627 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p130 G) → (p257 G) → (¬p259 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2628 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p130 G) → (p259 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2629 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p130 G) → (p327 G) → (¬p259 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2630 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p130 G) → (p259 G) → (¬p261 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2632 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p130 G) → (p328 G) → (¬p261 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h2637 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p131 G) → (¬p325 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2638 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p131 G) → (¬p265 G) → (p325 G) → (¬p326 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h2639 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p131 G) → (p265 G) → (¬p326 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2640 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p131 G) → (p326 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2641 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p131 G) → (p265 G) → (¬p267 G) → (p326 G) → (¬p327 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2642 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p131 G) → (p267 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2643 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p131 G) → (p327 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2644 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p131 G) → (p267 G) → (¬p269 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2645 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p131 G) → (p269 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2647 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p131 G) → (p269 G) → (¬p271 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2648 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p131 G) → (p271 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2653 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p132 G) → (¬p326 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2655 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p132 G) → (p275 G) → (¬p327 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2657 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p132 G) → (p275 G) → (¬p277 G) → (p327 G) → (¬p328 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2658 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p132 G) → (p277 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2660 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p132 G) → (p277 G) → (¬p279 G) → (p328 G) → (¬p329 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2661 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p132 G) → (p279 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2666 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p133 G) → (¬p325 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=1) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h2667 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p133 G) → (¬p326 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=1) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h2668 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p133 G) → (¬p327 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=1) (j:=5) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h2670 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p133 G) → (p285 G) → (¬p328 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h2673 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p133 G) → (p287 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2676 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p133 G) → (p289 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2682 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p134 G) → (¬p328 G) → False :=
  fun v0 v1 => equal_level (n:=7) G v0 (level_lo (i:=1) (j:=6) (n:=7) G (by decide) (by decide) (by decide)) v1

theorem h2684 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p134 G) → (p295 G) → (¬p329 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h2687 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p134 G) → (p297 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2688 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p134 G) → (p299 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0 v1 (level_hi (i:=2) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h2695 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p135 G) → (¬p329 G) → False :=
  fun v0 v1 => equal_level (n:=8) G v0 (level_lo (i:=1) (j:=7) (n:=8) G (by decide) (by decide) (by decide)) v1

theorem h2697 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p135 G) → (p305 G) → False :=
  fun v0 v1 => equal_level (n:=9) G v0 v1 (level_hi (i:=2) (j:=1) (n:=9) G cap (by decide) (by decide) (by decide))

theorem h2714 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p137 G) → (p265 G) → (¬p330 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h2715 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p137 G) → (p330 G) → (¬p265 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h2716 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p137 G) → (p265 G) → (¬p267 G) → (p330 G) → (¬p331 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2717 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p137 G) → (p267 G) → (¬p331 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h2718 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p137 G) → (p331 G) → (¬p267 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h2719 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (¬p137 G) → (p267 G) → (¬p269 G) → (p331 G) → (¬p332 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h2720 {s : Nat} (G : Grid 4 9 s) (cap : s≤17) :
    (p137 G) → (p269 G) → (¬p332 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

end Green28R16.Case04x09K17

