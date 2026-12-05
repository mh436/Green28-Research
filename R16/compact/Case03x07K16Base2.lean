import Case03x07K16Base1

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case03x07K16

theorem h840 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p26 G) → (p126 G) → (¬p128 G) → (p125 G) → (¬p127 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h841 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p128 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h842 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p127 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h843 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p26 G) → (p128 G) → (¬p130 G) → (p127 G) → (¬p129 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h844 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p130 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h845 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p129 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h846 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p26 G) → (p130 G) → (¬p132 G) → (p129 G) → (¬p131 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h847 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p132 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h848 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p131 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h849 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p26 G) → (p132 G) → (¬p134 G) → (p131 G) → (¬p133 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h850 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p134 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h851 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p133 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h854 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p26 G) → (p135 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h856 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (¬p123 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h857 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p27 G) → (¬p138 G) → (p123 G) → (¬p125 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h858 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p138 G) → (¬p125 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h859 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p125 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h860 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p27 G) → (p138 G) → (¬p140 G) → (p125 G) → (¬p127 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h861 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p140 G) → (¬p127 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h862 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p127 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h863 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p27 G) → (p140 G) → (¬p142 G) → (p127 G) → (¬p129 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h864 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p142 G) → (¬p129 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h865 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p129 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h866 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p27 G) → (p142 G) → (¬p144 G) → (p129 G) → (¬p131 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h867 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p144 G) → (¬p131 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h868 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p131 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h869 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p27 G) → (p144 G) → (¬p146 G) → (p131 G) → (¬p133 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h870 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p146 G) → (¬p133 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h871 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p133 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h872 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p27 G) → (p146 G) → (¬p148 G) → (p133 G) → (¬p135 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h873 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p148 G) → (¬p135 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h876 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p27 G) → (p150 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h879 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p28 G) → (¬p152 G) → (p125 G) → (¬p127 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h882 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p28 G) → (p152 G) → (¬p154 G) → (p127 G) → (¬p129 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h885 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p28 G) → (p154 G) → (¬p156 G) → (p129 G) → (¬p131 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h888 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p28 G) → (p156 G) → (¬p158 G) → (p131 G) → (¬p133 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h891 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p28 G) → (p158 G) → (¬p160 G) → (p133 G) → (¬p135 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h894 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p28 G) → (p160 G) → (¬p162 G) → (p135 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=3) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h899 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p137 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h900 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p29 G) → (p138 G) → (¬p140 G) → (p137 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h901 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p140 G) → (¬p139 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h902 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p139 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h903 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p29 G) → (p140 G) → (¬p142 G) → (p139 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h904 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p142 G) → (¬p141 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h905 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p141 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h906 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p29 G) → (p142 G) → (¬p144 G) → (p141 G) → (¬p143 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h907 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p144 G) → (¬p143 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h908 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p143 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h909 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p29 G) → (p144 G) → (¬p146 G) → (p143 G) → (¬p145 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h910 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p146 G) → (¬p145 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h911 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p145 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h912 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p29 G) → (p146 G) → (¬p148 G) → (p145 G) → (¬p147 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h913 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p148 G) → (¬p147 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h914 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p147 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h915 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p29 G) → (p148 G) → (¬p150 G) → (p147 G) → (¬p149 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h917 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p29 G) → (p149 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h923 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p30 G) → (p152 G) → (¬p154 G) → (p139 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h932 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p30 G) → (p158 G) → (¬p160 G) → (p145 G) → (¬p147 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h935 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p30 G) → (p160 G) → (¬p162 G) → (p147 G) → (¬p149 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h938 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p30 G) → (p162 G) → (¬p164 G) → (p149 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=4) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=1) (j:=4) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h952 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p31 G) → (p158 G) → (¬p160 G) → (p157 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h955 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p31 G) → (p160 G) → (¬p162 G) → (p159 G) → (¬p161 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h958 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p31 G) → (p162 G) → (¬p164 G) → (p161 G) → (¬p163 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h961 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p31 G) → (p164 G) → (p163 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=1) (l:=5) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=1) (j:=5) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h983 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p33 G) → (¬p96 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=2) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h986 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p33 G) → (p96 G) → (¬p98 G) → (p172 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h995 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p33 G) → (p102 G) → (¬p104 G) → (p175 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=2) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1006 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p34 G) → (¬p110 G) → (p172 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=3) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1009 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p34 G) → (p110 G) → (¬p112 G) → (p173 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1015 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p34 G) → (p114 G) → (¬p116 G) → (p175 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1018 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p34 G) → (p116 G) → (¬p118 G) → (p176 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1028 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p35 G) → (¬p124 G) → (p173 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1031 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p35 G) → (p124 G) → (¬p126 G) → (p174 G) → (¬p175 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1037 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p35 G) → (p128 G) → (¬p130 G) → (p176 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1040 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p35 G) → (p130 G) → (¬p132 G) → (p177 G) → (¬p178 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1049 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p36 G) → (¬p138 G) → (p174 G) → (¬p175 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1058 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p36 G) → (p142 G) → (¬p144 G) → (p177 G) → (¬p178 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=0) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1078 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p37 G) → (p156 G) → (¬p158 G) → (p178 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1083 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p38 G) → (¬p96 G) → False :=
  fun v0 v1 => equal_level (n:=3) G v0.symm (level_lo (i:=2) (j:=1) (n:=3) G (by decide) (by decide) (by decide)) v1

theorem h1086 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p38 G) → (p179 G) → (¬p98 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1089 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p38 G) → (p180 G) → (¬p100 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1092 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p38 G) → (p181 G) → (¬p102 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1095 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p38 G) → (p182 G) → (¬p104 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1098 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p38 G) → (p183 G) → (¬p106 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1101 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p38 G) → (p184 G) → (¬p108 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1103 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p38 G) → (p185 G) → False :=
  fun v0 v1 => equal_level (n:=10) G v0.symm v1 (level_hi (i:=0) (j:=2) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1105 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p110 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1106 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p179 G) → (¬p110 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1107 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p39 G) → (p110 G) → (¬p112 G) → (p179 G) → (¬p180 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1108 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p112 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1109 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p180 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1110 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p39 G) → (p112 G) → (¬p114 G) → (p180 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1111 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p114 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1112 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p181 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1113 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p39 G) → (p114 G) → (¬p116 G) → (p181 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1114 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p116 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1115 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p182 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1116 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p39 G) → (p116 G) → (¬p118 G) → (p182 G) → (¬p183 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=1) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1117 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p118 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1118 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p183 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1121 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p184 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1124 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p39 G) → (p185 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1126 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (¬p179 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=4) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1128 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (p124 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1129 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (p180 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1130 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p40 G) → (p124 G) → (¬p126 G) → (p180 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1131 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (p126 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1132 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (p181 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1134 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (p128 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1135 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (p182 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1137 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (p130 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1138 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (p183 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1139 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p40 G) → (p130 G) → (¬p132 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1140 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (p132 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1141 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (p184 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1144 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p40 G) → (p185 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1147 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (¬p179 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0 (level_lo (i:=0) (j:=5) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1148 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (¬p180 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1149 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p41 G) → (¬p138 G) → (p180 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1150 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (p138 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1151 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (p181 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1152 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p41 G) → (p138 G) → (¬p140 G) → (p181 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1153 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (p140 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1154 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (p182 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1156 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (p142 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1157 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (p183 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1158 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p41 G) → (p142 G) → (¬p144 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1159 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (p144 G) → (¬p184 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1160 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (p184 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1162 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (p146 G) → (¬p185 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1163 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p41 G) → (p185 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1170 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p42 G) → (¬p152 G) → (p181 G) → (¬p182 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=0) (j:=6) (n:=6) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1179 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p42 G) → (p156 G) → (¬p158 G) → (p184 G) → (¬p185 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1182 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p42 G) → (p158 G) → (¬p160 G) → (p185 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=1) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=1) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1186 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p43 G) → (¬p110 G) → False :=
  fun v0 v1 => equal_level (n:=4) G v0.symm (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v1

theorem h1187 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p43 G) → (p110 G) → (¬p112 G) → (¬p186 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=3) (k:=2) (l:=2) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 (level_lo (i:=2) (j:=2) (n:=4) G (by decide) (by decide) (by decide)) v3

theorem h1189 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p43 G) → (p186 G) → (¬p112 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1191 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p43 G) → (p114 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1192 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p43 G) → (p187 G) → (¬p114 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1195 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p43 G) → (p188 G) → (¬p116 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1198 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p43 G) → (p189 G) → (¬p118 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1201 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p43 G) → (p190 G) → (¬p120 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1204 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p43 G) → (p191 G) → (¬p122 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1206 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p43 G) → (p192 G) → False :=
  fun v0 v1 => equal_level (n:=11) G v0.symm v1 (level_hi (i:=0) (j:=3) (n:=11) G cap (by decide) (by decide) (by decide))

theorem h1209 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p44 G) → (p186 G) → (¬p124 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1210 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p44 G) → (p124 G) → (¬p126 G) → (p186 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1211 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p44 G) → (p126 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1212 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p44 G) → (p187 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1213 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p44 G) → (p126 G) → (¬p128 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1215 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p44 G) → (p188 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1216 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p44 G) → (p128 G) → (¬p130 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1217 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p44 G) → (p130 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1218 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p44 G) → (p189 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1219 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p44 G) → (p130 G) → (¬p132 G) → (p189 G) → (¬p190 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1221 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p44 G) → (p190 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1222 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p44 G) → (p132 G) → (¬p134 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1224 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p44 G) → (p191 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1225 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p44 G) → (p134 G) → (¬p136 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1227 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p44 G) → (p192 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1229 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (¬p186 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0 (level_lo (i:=0) (j:=5) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1231 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p138 G) → (¬p187 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1232 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p187 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1233 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p45 G) → (p138 G) → (¬p140 G) → (p187 G) → (¬p188 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1234 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p140 G) → (¬p188 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1235 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p188 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1236 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p45 G) → (p140 G) → (¬p142 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1237 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p142 G) → (¬p189 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1238 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p189 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1240 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p144 G) → (¬p190 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1241 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p190 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1242 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p45 G) → (p144 G) → (¬p146 G) → (p190 G) → (¬p191 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1243 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p146 G) → (¬p191 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1244 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p191 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1245 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p45 G) → (p146 G) → (¬p148 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1246 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p148 G) → (¬p192 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1247 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p192 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1248 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p45 G) → (p148 G) → (¬p150 G) → (p192 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=5) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1249 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p45 G) → (p150 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0 v1 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1255 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p46 G) → (p152 G) → (¬p154 G) → (p188 G) → (¬p189 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1264 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p46 G) → (p158 G) → (¬p160 G) → (p191 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=10) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1267 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p46 G) → (p160 G) → (¬p162 G) → (p192 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=2) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=2) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1270 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p47 G) → (¬p124 G) → False :=
  fun v0 v1 => equal_level (n:=5) G v0.symm (level_lo (i:=2) (j:=3) (n:=5) G (by decide) (by decide) (by decide)) v1

theorem h1273 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p47 G) → (p193 G) → (¬p126 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1274 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p47 G) → (p126 G) → (¬p128 G) → (p193 G) → (¬p194 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=4) (k:=2) (l:=3) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1276 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p47 G) → (p194 G) → (¬p128 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1279 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p47 G) → (p195 G) → (¬p130 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1282 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p47 G) → (p196 G) → (¬p132 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1285 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p47 G) → (p197 G) → (¬p134 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1288 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p47 G) → (p198 G) → (¬p136 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1290 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p47 G) → (p199 G) → False :=
  fun v0 v1 => equal_level (n:=12) G v0.symm v1 (level_hi (i:=0) (j:=4) (n:=12) G cap (by decide) (by decide) (by decide))

theorem h1293 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p193 G) → (¬p138 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1295 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p140 G) → (¬p194 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1296 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p194 G) → (¬p140 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1298 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p142 G) → (¬p195 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1299 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p195 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1301 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p144 G) → (¬p196 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0 v1 v2

theorem h1302 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p196 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1304 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p146 G) → (¬p197 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0 v1 v2

theorem h1305 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p197 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1307 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p148 G) → (¬p198 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0 v1 v2

theorem h1308 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p198 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1311 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p48 G) → (p199 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1320 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p49 G) → (p154 G) → (¬p156 G) → (p195 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1329 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p49 G) → (p160 G) → (¬p162 G) → (p198 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=11) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1332 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p49 G) → (p162 G) → (¬p164 G) → (p199 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=3) (n:=12) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=3) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1334 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p50 G) → (¬p138 G) → False :=
  fun v0 v1 => equal_level (n:=6) G v0.symm (level_lo (i:=2) (j:=4) (n:=6) G (by decide) (by decide) (by decide)) v1

theorem h1340 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p50 G) → (p201 G) → (¬p142 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1343 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p50 G) → (p202 G) → (¬p144 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

theorem h1346 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p50 G) → (p203 G) → (¬p146 G) → False :=
  fun v0 v1 v2 => equal_level (n:=10) G v0.symm v1 v2

theorem h1349 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p50 G) → (p204 G) → (¬p148 G) → False :=
  fun v0 v1 v2 => equal_level (n:=11) G v0.symm v1 v2

theorem h1352 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p50 G) → (p205 G) → (¬p150 G) → False :=
  fun v0 v1 v2 => equal_level (n:=12) G v0.symm v1 v2

theorem h1354 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p50 G) → (p206 G) → False :=
  fun v0 v1 => equal_level (n:=13) G v0.symm v1 (level_hi (i:=0) (j:=5) (n:=13) G cap (by decide) (by decide) (by decide))

theorem h1376 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p51 G) → (p164 G) → (p206 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=0) (j:=6) (k:=2) (l:=4) (n:=13) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=0) (j:=6) (n:=14) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=4) (n:=14) G cap (by decide) (by decide) (by decide))

theorem h1398 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p53 G) → (¬p95 G) → (¬p172 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=2) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=1) (n:=2) G (by decide) (by decide) (by decide)) v1 (level_lo (i:=2) (j:=0) (n:=2) G (by decide) (by decide) (by decide)) v2

theorem h1401 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p53 G) → (p95 G) → (¬p97 G) → (p172 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1407 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p53 G) → (p99 G) → (¬p101 G) → (p174 G) → (¬p175 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1410 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p53 G) → (p101 G) → (¬p103 G) → (p175 G) → (¬p176 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=6) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1413 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p53 G) → (p103 G) → (¬p105 G) → (p176 G) → (¬p177 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=7) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1419 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p53 G) → (p107 G) → (p178 G) → False :=
  fun v0 v1 v2 => equal_from_levels (i:=1) (j:=1) (k:=2) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 (level_hi (i:=1) (j:=1) (n:=10) G cap (by decide) (by decide) (by decide)) v2 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1421 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p54 G) → (¬p109 G) → (p172 G) → (¬p173 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=3) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=2) (n:=3) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1424 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p54 G) → (p109 G) → (¬p111 G) → (p173 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1427 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p54 G) → (p111 G) → (¬p113 G) → (p174 G) → (¬p175 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1439 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p54 G) → (p119 G) → (¬p121 G) → (p178 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1443 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p55 G) → (¬p123 G) → (p173 G) → (¬p174 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 (level_lo (i:=1) (j:=3) (n:=4) G (by decide) (by decide) (by decide)) v1 v2 v3

theorem h1446 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p55 G) → (p123 G) → (¬p125 G) → (p174 G) → (¬p175 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1458 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p55 G) → (p131 G) → (¬p133 G) → (p178 G) → False :=
  fun v0 v1 v2 v3 => equal_from_levels (i:=1) (j:=3) (k:=2) (l:=0) (n:=9) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (level_hi (i:=2) (j:=0) (n:=10) G cap (by decide) (by decide) (by decide))

theorem h1516 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p109 G) → (¬p179 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0 v1 v2

theorem h1517 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p179 G) → (¬p109 G) → False :=
  fun v0 v1 v2 => equal_level (n:=4) G v0.symm v1 v2

theorem h1518 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p59 G) → (p109 G) → (¬p111 G) → (p179 G) → (¬p180 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=4) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1519 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p111 G) → (¬p180 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0 v1 v2

theorem h1520 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p180 G) → (¬p111 G) → False :=
  fun v0 v1 v2 => equal_level (n:=5) G v0.symm v1 v2

theorem h1521 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p59 G) → (p111 G) → (¬p113 G) → (p180 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=5) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1522 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p113 G) → (¬p181 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0 v1 v2

theorem h1523 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p181 G) → (¬p113 G) → False :=
  fun v0 v1 v2 => equal_level (n:=6) G v0.symm v1 v2

theorem h1525 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p115 G) → (¬p182 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0 v1 v2

theorem h1526 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p182 G) → (¬p115 G) → False :=
  fun v0 v1 v2 => equal_level (n:=7) G v0.symm v1 v2

theorem h1528 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p117 G) → (¬p183 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0 v1 v2

theorem h1529 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p183 G) → (¬p117 G) → False :=
  fun v0 v1 v2 => equal_level (n:=8) G v0.symm v1 v2

theorem h1530 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (¬p59 G) → (p117 G) → (¬p119 G) → (p183 G) → (¬p184 G) → False :=
  fun v0 v1 v2 v3 v4 => equal_from_levels (i:=1) (j:=2) (k:=2) (l:=1) (n:=8) G (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 v4

theorem h1532 {s : Nat} (G : Grid 3 7 s) (cap : s≤16) :
    (p59 G) → (p184 G) → (¬p119 G) → False :=
  fun v0 v1 v2 => equal_level (n:=9) G v0.symm v1 v2

end Green28R16.Case03x07K16

