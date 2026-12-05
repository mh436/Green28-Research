import Case03x07K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x07K17

theorem h872 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p120 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h873 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p23 G) → (p135 G) → (¬p137 G) → (p120 G) → (¬p122 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h874 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p137 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h875 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p122 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h876 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p23 G) → (p137 G) → (¬p139 G) → (p122 G) → (¬p124 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h877 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p139 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h878 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p124 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h879 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p23 G) → (p139 G) → (¬p141 G) → (p124 G) → (¬p126 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h880 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p141 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h881 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p126 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h882 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p23 G) → (p141 G) → (¬p143 G) → (p126 G) → (¬p128 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h883 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p143 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h884 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p23 G) → (p128 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h887 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p24 G) → (¬p114 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h888 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p24 G) → (¬p116 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h889 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p24 G) → (¬p147 G) → (p116 G) → (¬p118 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h890 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p24 G) → (p147 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h893 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p24 G) → (p149 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h896 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p24 G) → (p151 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h899 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p24 G) → (p153 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h902 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p24 G) → (p155 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h903 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p24 G) → (p126 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h905 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p24 G) → (p157 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h906 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p24 G) → (p128 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h908 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p24 G) → (p159 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h922 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p25 G) → (p167 G) → (¬p169 G) → (p124 G) → (¬p126 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h932 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p26 G) → (¬p131 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v2

theorem h934 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p130 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h935 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p26 G) → (p131 G) → (¬p133 G) → (p130 G) → (¬p132 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h936 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p133 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h937 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p132 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h938 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p26 G) → (p133 G) → (¬p135 G) → (p132 G) → (¬p134 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h939 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p135 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h940 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p134 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h941 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p26 G) → (p135 G) → (¬p137 G) → (p134 G) → (¬p136 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h942 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p137 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h943 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p136 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h944 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p26 G) → (p137 G) → (¬p139 G) → (p136 G) → (¬p138 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h945 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p139 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h946 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p138 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h947 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p26 G) → (p139 G) → (¬p141 G) → (p138 G) → (¬p140 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h948 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p141 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h949 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p140 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h950 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p26 G) → (p141 G) → (¬p143 G) → (p140 G) → (¬p142 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h951 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p143 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h952 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p142 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h955 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p26 G) → (p144 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h957 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (¬p130 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h958 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p27 G) → (¬p147 G) → (p130 G) → (¬p132 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h959 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p147 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h960 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p132 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h961 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p27 G) → (p147 G) → (¬p149 G) → (p132 G) → (¬p134 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h962 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p149 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h963 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p134 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h964 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p27 G) → (p149 G) → (¬p151 G) → (p134 G) → (¬p136 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h965 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p151 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h966 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p136 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h967 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p27 G) → (p151 G) → (¬p153 G) → (p136 G) → (¬p138 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h968 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p153 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h969 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p138 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h970 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p27 G) → (p153 G) → (¬p155 G) → (p138 G) → (¬p140 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h971 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p155 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h972 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p140 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h973 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p27 G) → (p155 G) → (¬p157 G) → (p140 G) → (¬p142 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h974 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p157 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h975 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p142 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h976 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p27 G) → (p157 G) → (¬p159 G) → (p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h977 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p27 G) → (p159 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h992 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p28 G) → (p167 G) → (¬p169 G) → (p138 G) → (¬p140 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h998 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p28 G) → (p171 G) → (¬p173 G) → (p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1004 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p29 G) → (¬p147 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1005 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p147 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1006 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p146 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1007 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p29 G) → (p147 G) → (¬p149 G) → (p146 G) → (¬p148 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1008 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p149 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1009 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p148 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1010 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p29 G) → (p149 G) → (¬p151 G) → (p148 G) → (¬p150 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1011 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p151 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1012 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p150 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1013 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p29 G) → (p151 G) → (¬p153 G) → (p150 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1014 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p153 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1015 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p152 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1016 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p29 G) → (p153 G) → (¬p155 G) → (p152 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1017 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p155 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1018 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p154 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1019 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p29 G) → (p155 G) → (¬p157 G) → (p154 G) → (¬p156 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1020 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p157 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1021 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p156 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1022 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p29 G) → (p157 G) → (¬p159 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1023 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p159 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1024 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p158 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1025 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p29 G) → (p159 G) → (¬p161 G) → (p158 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1027 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p29 G) → (p160 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1045 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p30 G) → (p171 G) → (¬p173 G) → (p156 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1048 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p30 G) → (p173 G) → (¬p175 G) → (p158 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1068 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p31 G) → (p171 G) → (¬p173 G) → (p170 G) → (¬p172 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1074 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p31 G) → (p175 G) → (¬p177 G) → (p174 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1077 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p31 G) → (p177 G) → (p176 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=5) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1102 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p33 G) → (¬p99 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1114 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p33 G) → (p105 G) → (¬p107 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1128 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p34 G) → (¬p115 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1140 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p34 G) → (p121 G) → (¬p123 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1143 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p34 G) → (p123 G) → (¬p125 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1153 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p35 G) → (¬p131 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1165 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p35 G) → (p137 G) → (¬p139 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1168 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p35 G) → (p139 G) → (¬p141 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1189 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p36 G) → (p153 G) → (¬p155 G) → (p192 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1212 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p37 G) → (p169 G) → (¬p171 G) → (p193 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1217 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p38 G) → (¬p99 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1220 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p38 G) → (p194 G) → (¬p101 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1223 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p38 G) → (p195 G) → (¬p103 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1226 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p38 G) → (p196 G) → (¬p105 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1229 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p38 G) → (p197 G) → (¬p107 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1232 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p38 G) → (p198 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1235 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p38 G) → (p199 G) → (¬p111 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1238 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p38 G) → (p200 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1240 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p38 G) → (p201 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1242 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p115 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1243 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p194 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1244 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p39 G) → (p115 G) → (¬p117 G) → (p194 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1245 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p117 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1246 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p195 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1247 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p39 G) → (p117 G) → (¬p119 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1248 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p119 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1249 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p196 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1250 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p39 G) → (p119 G) → (¬p121 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1251 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p121 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1252 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p197 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1253 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p39 G) → (p121 G) → (¬p123 G) → (p197 G) → (¬p198 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1254 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p123 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1255 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p198 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1256 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p39 G) → (p123 G) → (¬p125 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1257 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p125 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1258 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p199 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1261 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p200 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1264 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p39 G) → (p201 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1266 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (¬p194 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1268 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p131 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1269 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p195 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1270 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p40 G) → (p131 G) → (¬p133 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1271 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p133 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1272 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p196 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1273 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p40 G) → (p133 G) → (¬p135 G) → (p196 G) → (¬p197 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1274 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p135 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1275 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p197 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1277 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p137 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1278 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p198 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1279 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p40 G) → (p137 G) → (¬p139 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1280 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p139 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1281 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p199 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1283 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p141 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1284 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p200 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1286 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p143 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1287 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p40 G) → (p201 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1290 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (¬p194 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1291 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (¬p195 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1293 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p147 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1294 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p196 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1296 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p149 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1297 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p197 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1299 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p151 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1300 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p198 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1302 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p153 G) → (¬p199 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1303 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p199 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1304 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p41 G) → (p153 G) → (¬p155 G) → (p199 G) → (¬p200 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1305 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p155 G) → (¬p200 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1306 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p200 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1307 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p41 G) → (p155 G) → (¬p157 G) → (p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1308 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p157 G) → (¬p201 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1309 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p201 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1311 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p41 G) → (p159 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1331 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p42 G) → (p171 G) → (¬p173 G) → (p201 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1335 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p43 G) → (¬p115 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1338 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p43 G) → (p202 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1341 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p43 G) → (p203 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1344 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p43 G) → (p204 G) → (¬p121 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1347 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p43 G) → (p205 G) → (¬p123 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1350 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p43 G) → (p206 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1353 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p43 G) → (p207 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1356 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p43 G) → (p208 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1358 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p43 G) → (p209 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1361 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p44 G) → (p202 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1364 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p44 G) → (p203 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1365 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p44 G) → (p133 G) → (¬p135 G) → (p203 G) → (¬p204 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1367 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p44 G) → (p204 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1370 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p44 G) → (p205 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1373 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p44 G) → (p206 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1374 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p44 G) → (p139 G) → (¬p141 G) → (p206 G) → (¬p207 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1376 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p44 G) → (p207 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1377 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p44 G) → (p141 G) → (¬p143 G) → (p207 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1379 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p44 G) → (p208 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1382 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p44 G) → (p209 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1386 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p147 G) → (¬p203 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1387 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p203 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1389 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p149 G) → (¬p204 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1390 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p204 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1392 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p151 G) → (¬p205 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1393 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p205 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1395 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p153 G) → (¬p206 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1396 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p206 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1398 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p155 G) → (¬p207 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1399 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p207 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1401 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p157 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1402 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p208 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1403 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p45 G) → (p157 G) → (¬p159 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1404 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p159 G) → (¬p209 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1405 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p209 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1407 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p45 G) → (p161 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1428 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p46 G) → (p173 G) → (¬p175 G) → (p209 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1431 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p47 G) → (¬p131 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1434 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p47 G) → (p210 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1437 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p47 G) → (p211 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1439 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p47 G) → (p137 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1440 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p47 G) → (p212 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1443 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p47 G) → (p213 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1446 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p47 G) → (p214 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1449 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p47 G) → (p215 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1452 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p47 G) → (p216 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1454 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p47 G) → (p217 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1459 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p149 G) → (¬p211 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1460 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p211 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1461 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p48 G) → (p149 G) → (¬p151 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1462 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p151 G) → (¬p212 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1463 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p212 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1465 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p153 G) → (¬p213 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1466 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p213 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1468 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p155 G) → (¬p214 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1469 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p214 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1471 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p157 G) → (¬p215 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1472 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p215 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1474 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p159 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1475 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p216 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1476 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p48 G) → (p159 G) → (¬p161 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1478 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p48 G) → (p217 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1502 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (¬p49 G) → (p175 G) → (¬p177 G) → (p217 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1504 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p50 G) → (¬p147 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1507 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p50 G) → (p218 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1510 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p50 G) → (p219 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1513 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p50 G) → (p220 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1516 {s : Nat} (G : Grid 3 7 s) (cap : s≤17) :
    (p50 G) → (p221 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

end Green28R16.Case03x07K17

