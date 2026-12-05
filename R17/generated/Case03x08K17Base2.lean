import Case03x08K17Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x08K17

theorem h844 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p22 G) → (p164 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h847 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p22 G) → (p166 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h854 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p23 G) → (¬p119 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h855 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p23 G) → (¬p121 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h856 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p23 G) → (¬p123 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h858 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p23 G) → (p174 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h861 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p23 G) → (p176 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h864 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p23 G) → (p178 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h888 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p25 G) → (¬p132 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v2

theorem h889 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p25 G) → (p132 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h890 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p25 G) → (p131 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h891 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p25 G) → (p132 G) → (¬p134 G) → (p131 G) → (¬p133 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h892 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p25 G) → (p134 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h893 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p25 G) → (p133 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h894 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p25 G) → (p134 G) → (¬p136 G) → (p133 G) → (¬p135 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h895 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p25 G) → (p136 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h896 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p25 G) → (p135 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h897 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p25 G) → (p136 G) → (¬p138 G) → (p135 G) → (¬p137 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h898 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p25 G) → (p138 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h899 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p25 G) → (p137 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h900 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p25 G) → (p138 G) → (¬p140 G) → (p137 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h901 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p25 G) → (p140 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h902 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p25 G) → (p139 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h903 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p25 G) → (p140 G) → (¬p142 G) → (p139 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h905 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p25 G) → (p141 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h910 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (¬p131 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h911 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p26 G) → (¬p146 G) → (p131 G) → (¬p133 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h912 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (p146 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h913 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (p133 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h914 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p26 G) → (p146 G) → (¬p148 G) → (p133 G) → (¬p135 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h915 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (p148 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h916 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (p135 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h917 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p26 G) → (p148 G) → (¬p150 G) → (p135 G) → (¬p137 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h918 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (p150 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h919 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (p137 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h920 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p26 G) → (p150 G) → (¬p152 G) → (p137 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h921 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (p152 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h922 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (p139 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h923 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p26 G) → (p152 G) → (¬p154 G) → (p139 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h924 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (p154 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h925 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (p141 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h926 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p26 G) → (p154 G) → (¬p156 G) → (p141 G) → (¬p143 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h927 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p26 G) → (p156 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h931 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (¬p131 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h932 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (¬p133 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h933 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p27 G) → (¬p160 G) → (p133 G) → (¬p135 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h934 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (p160 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h935 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (p135 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h936 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p27 G) → (p160 G) → (¬p162 G) → (p135 G) → (¬p137 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h937 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (p162 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h938 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (p137 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h939 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p27 G) → (p162 G) → (¬p164 G) → (p137 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h940 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (p164 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h941 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (p139 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h942 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p27 G) → (p164 G) → (¬p166 G) → (p139 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h943 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (p166 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h944 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (p141 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h945 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p27 G) → (p166 G) → (¬p168 G) → (p141 G) → (¬p143 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h946 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (p168 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h949 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p27 G) → (p170 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h951 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p28 G) → (¬p131 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=6) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h952 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p28 G) → (¬p133 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h953 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p28 G) → (¬p135 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h955 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p28 G) → (p174 G) → (¬p137 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h958 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p28 G) → (p176 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h960 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p28 G) → (p176 G) → (¬p178 G) → (p139 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h961 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p28 G) → (p178 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h963 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p28 G) → (p178 G) → (¬p180 G) → (p141 G) → (¬p143 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h964 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p28 G) → (p180 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h967 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p28 G) → (p182 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0 v1 (level_hi (i:=1) (j:=2) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h968 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p28 G) → (p184 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=1) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h989 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p146 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h990 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p145 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h991 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p30 G) → (p146 G) → (¬p148 G) → (p145 G) → (¬p147 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h992 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p148 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h993 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p147 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h994 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p30 G) → (p148 G) → (¬p150 G) → (p147 G) → (¬p149 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h995 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p150 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h996 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p149 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h997 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p30 G) → (p150 G) → (¬p152 G) → (p149 G) → (¬p151 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h998 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p152 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h999 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p151 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1000 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p30 G) → (p152 G) → (¬p154 G) → (p151 G) → (¬p153 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1001 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p154 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1002 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p153 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1003 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p30 G) → (p154 G) → (¬p156 G) → (p153 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1004 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p156 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1005 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p155 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1006 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p30 G) → (p156 G) → (¬p158 G) → (p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1008 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p30 G) → (p157 G) → (¬p158 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1010 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (¬p145 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1011 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p31 G) → (¬p160 G) → (p145 G) → (¬p147 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1012 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p160 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1013 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p147 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1014 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p31 G) → (p160 G) → (¬p162 G) → (p147 G) → (¬p149 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1015 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p162 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1016 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p149 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1017 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p31 G) → (p162 G) → (¬p164 G) → (p149 G) → (¬p151 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1018 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p164 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1019 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p151 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1020 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p31 G) → (p164 G) → (¬p166 G) → (p151 G) → (¬p153 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1021 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p166 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1022 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p153 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1023 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p31 G) → (p166 G) → (¬p168 G) → (p153 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1024 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p168 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1025 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p155 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1027 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p170 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1028 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p157 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1030 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p31 G) → (p172 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1031 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (¬p145 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=6) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1032 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (¬p147 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1034 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p174 G) → (¬p149 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1035 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p149 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1036 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p32 G) → (p174 G) → (¬p176 G) → (p149 G) → (¬p151 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1037 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p176 G) → (¬p151 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1038 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p151 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1039 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p32 G) → (p176 G) → (¬p178 G) → (p151 G) → (¬p153 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1040 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p178 G) → (¬p153 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1041 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p153 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1042 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p32 G) → (p178 G) → (¬p180 G) → (p153 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1043 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p180 G) → (¬p155 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1044 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p155 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1045 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p32 G) → (p180 G) → (¬p182 G) → (p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1046 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p182 G) → (¬p157 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1047 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p157 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1049 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p184 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1050 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p32 G) → (p186 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0 v1 (level_hi (i:=1) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1060 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p33 G) → (p190 G) → (¬p192 G) → (p153 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1063 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p33 G) → (p192 G) → (¬p194 G) → (p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1066 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p33 G) → (p194 G) → (¬p196 G) → (p157 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1070 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p34 G) → (¬p160 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=1) (j:=4) (n:=5) G (by decide) (by decide) (by decide)) v2

theorem h1071 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p160 G) → (¬p159 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1072 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p159 G) → (¬p160 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1073 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p34 G) → (p160 G) → (¬p162 G) → (p159 G) → (¬p161 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1074 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p162 G) → (¬p161 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1075 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p161 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1076 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p34 G) → (p162 G) → (¬p164 G) → (p161 G) → (¬p163 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1077 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p164 G) → (¬p163 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1078 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p163 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1079 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p34 G) → (p164 G) → (¬p166 G) → (p163 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1080 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p166 G) → (¬p165 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1081 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p165 G) → (¬p166 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1082 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p34 G) → (p166 G) → (¬p168 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1083 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p168 G) → (¬p167 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1084 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p167 G) → (¬p168 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1085 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p34 G) → (p168 G) → (¬p170 G) → (p167 G) → (¬p169 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1086 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p170 G) → (¬p169 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1087 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p169 G) → (¬p170 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1089 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p172 G) → (¬p171 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1090 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p34 G) → (p171 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1091 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p34 G) → (p172 G) → (p171 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1096 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p35 G) → (p174 G) → (¬p176 G) → (p161 G) → (¬p163 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1099 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p35 G) → (p176 G) → (¬p178 G) → (p163 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1101 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p35 G) → (p165 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1102 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p35 G) → (p178 G) → (¬p180 G) → (p165 G) → (¬p167 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1105 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p35 G) → (p180 G) → (¬p182 G) → (p167 G) → (¬p169 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1108 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p35 G) → (p182 G) → (¬p184 G) → (p169 G) → (¬p171 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1124 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p36 G) → (p192 G) → (¬p194 G) → (p167 G) → (¬p169 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1127 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p36 G) → (p194 G) → (¬p196 G) → (p169 G) → (¬p171 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1130 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p36 G) → (p196 G) → (¬p198 G) → (p171 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1135 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p173 G) → (¬p174 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1136 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p37 G) → (p174 G) → (¬p176 G) → (p173 G) → (¬p175 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1137 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p176 G) → (¬p175 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1138 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p175 G) → (¬p176 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1139 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p37 G) → (p176 G) → (¬p178 G) → (p175 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1140 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p178 G) → (¬p177 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1141 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p177 G) → (¬p178 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1142 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p37 G) → (p178 G) → (¬p180 G) → (p177 G) → (¬p179 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1143 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p180 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1144 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p179 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1145 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p37 G) → (p180 G) → (¬p182 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1146 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p182 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1147 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p181 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1148 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p37 G) → (p182 G) → (¬p184 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1149 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p184 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0 v1 v2

theorem h1150 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1151 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p37 G) → (p184 G) → (¬p186 G) → (p183 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1153 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p37 G) → (p185 G) → (¬p186 G) → False :=
  fun v0 v1 v2 => equal_level (n:=13) G v0.symm v1 v2

theorem h1165 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p38 G) → (p192 G) → (¬p194 G) → (p179 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1168 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p38 G) → (p194 G) → (¬p196 G) → (p181 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1174 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p38 G) → (p198 G) → (¬p200 G) → (p185 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1185 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p39 G) → (p192 G) → (¬p194 G) → (p191 G) → (¬p193 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1188 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p39 G) → (p194 G) → (¬p196 G) → (p193 G) → (¬p195 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1197 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p39 G) → (p200 G) → (p199 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=7) (k:=1) (l:=6) (n:=14) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=7) (n:=15) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=6) (n:=15) G cap (by decide) (by decide) (by decide))

theorem h1219 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p41 G) → (¬p118 G) → (¬p208 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1242 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p42 G) → (¬p132 G) → (p208 G) → (¬p209 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1254 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p42 G) → (p138 G) → (¬p140 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1264 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p43 G) → (¬p146 G) → (p209 G) → (¬p210 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1273 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p43 G) → (p150 G) → (¬p152 G) → (p212 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1276 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p43 G) → (p152 G) → (¬p154 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1285 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p44 G) → (¬p160 G) → (p210 G) → (¬p211 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1294 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p44 G) → (p164 G) → (¬p166 G) → (p213 G) → (¬p214 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1305 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p45 G) → (¬p174 G) → (p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1336 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p47 G) → (¬p118 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1339 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p47 G) → (p215 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1342 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p47 G) → (p216 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1345 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p47 G) → (p217 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1348 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p47 G) → (p218 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1351 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p47 G) → (p219 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1354 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p47 G) → (p220 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1356 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p47 G) → (p221 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1360 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p48 G) → (p132 G) → (¬p134 G) → (p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1361 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p48 G) → (p134 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1362 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p48 G) → (p216 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1364 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p48 G) → (p136 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1365 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p48 G) → (p217 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1367 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p48 G) → (p138 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1368 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p48 G) → (p218 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1369 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p48 G) → (p138 G) → (¬p140 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1370 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p48 G) → (p140 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1371 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p48 G) → (p219 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1373 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p48 G) → (p142 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1374 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p48 G) → (p220 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1377 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p48 G) → (p221 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1379 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (¬p215 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1381 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (p146 G) → (¬p216 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1382 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (p216 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1383 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p49 G) → (p146 G) → (¬p148 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1384 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (p148 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1385 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (p217 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1386 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p49 G) → (p148 G) → (¬p150 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1387 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (p150 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1388 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (p218 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1389 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p49 G) → (p150 G) → (¬p152 G) → (p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1390 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (p152 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1391 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (p219 G) → (¬p152 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1392 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p49 G) → (p152 G) → (¬p154 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1393 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (p154 G) → (¬p220 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1394 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (p220 G) → (¬p154 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1395 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p49 G) → (p154 G) → (¬p156 G) → (p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1397 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p49 G) → (p221 G) → (¬p156 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1401 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p50 G) → (¬p216 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1402 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p50 G) → (¬p160 G) → (p216 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1403 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p50 G) → (p160 G) → (¬p217 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1405 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p50 G) → (p160 G) → (¬p162 G) → (p217 G) → (¬p218 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1406 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p50 G) → (p162 G) → (¬p218 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1407 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p50 G) → (p218 G) → (¬p162 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1409 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p50 G) → (p164 G) → (¬p219 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1410 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (p50 G) → (p219 G) → (¬p164 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1411 {s : Nat} (G : Grid 3 8 s) (cap : s≤17) :
    (¬p50 G) → (p164 G) → (¬p166 G) → (p219 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

end Green28R16.Case03x08K17

