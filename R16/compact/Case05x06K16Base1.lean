import Case05x06K16Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x06K16

theorem h329 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p2 G) → (¬p76 G) → (¬p80 G) → (¬p83 G) → (¬p85 G) → (¬p86 G) → (¬p91 G) → (¬p95 G) → (¬p98 G) → (¬p100 G) → (¬p101 G) → (¬p106 G) → (¬p110 G) → (¬p113 G) → (¬p115 G) → (¬p116 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=1) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h331 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p3 G) → (¬p27 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p31 G) → (¬p72 G) → (¬p73 G) → (¬p74 G) → (¬p75 G) → (¬p76 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h333 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p3 G) → (¬p32 G) → (¬p33 G) → (¬p34 G) → (¬p35 G) → (¬p77 G) → (¬p78 G) → (¬p79 G) → (¬p80 G) → (¬p117 G) → (¬p132 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h334 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p7 G) → (¬p32 G) → (¬p33 G) → (¬p34 G) → (¬p35 G) → (¬p77 G) → (¬p78 G) → (¬p79 G) → (¬p80 G) → (¬p117 G) → (¬p132 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h335 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p3 G) → (¬p36 G) → (¬p37 G) → (¬p38 G) → (¬p81 G) → (¬p82 G) → (¬p83 G) → (¬p118 G) → (¬p122 G) → (¬p133 G) → (¬p137 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h336 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p8 G) → (¬p36 G) → (¬p37 G) → (¬p38 G) → (¬p81 G) → (¬p82 G) → (¬p83 G) → (¬p118 G) → (¬p122 G) → (¬p133 G) → (¬p137 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h337 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p3 G) → (¬p39 G) → (¬p40 G) → (¬p84 G) → (¬p85 G) → (¬p119 G) → (¬p123 G) → (¬p126 G) → (¬p134 G) → (¬p138 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h338 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p9 G) → (¬p39 G) → (¬p40 G) → (¬p84 G) → (¬p85 G) → (¬p119 G) → (¬p123 G) → (¬p126 G) → (¬p134 G) → (¬p138 G) → (¬p141 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h339 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p3 G) → (¬p41 G) → (¬p86 G) → (¬p120 G) → (¬p124 G) → (¬p127 G) → (¬p129 G) → (¬p135 G) → (¬p139 G) → (¬p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h340 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p10 G) → (¬p41 G) → (¬p86 G) → (¬p120 G) → (¬p124 G) → (¬p127 G) → (¬p129 G) → (¬p135 G) → (¬p139 G) → (¬p142 G) → (¬p144 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h341 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p3 G) → (¬p121 G) → (¬p125 G) → (¬p128 G) → (¬p130 G) → (¬p131 G) → (¬p136 G) → (¬p140 G) → (¬p143 G) → (¬p145 G) → (¬p146 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=2) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h343 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p4 G) → (¬p42 G) → (¬p43 G) → (¬p44 G) → (¬p45 G) → (¬p46 G) → (¬p87 G) → (¬p88 G) → (¬p89 G) → (¬p90 G) → (¬p91 G) → (¬p117 G) → (¬p118 G) → (¬p119 G) → (¬p120 G) → (¬p121 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 => missing_partner (i:=3) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h345 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p4 G) → (¬p47 G) → (¬p48 G) → (¬p49 G) → (¬p50 G) → (¬p92 G) → (¬p93 G) → (¬p94 G) → (¬p95 G) → (¬p122 G) → (¬p123 G) → (¬p124 G) → (¬p125 G) → (¬p147 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h346 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p7 G) → (¬p47 G) → (¬p48 G) → (¬p49 G) → (¬p50 G) → (¬p92 G) → (¬p93 G) → (¬p94 G) → (¬p95 G) → (¬p122 G) → (¬p123 G) → (¬p124 G) → (¬p125 G) → (¬p147 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h347 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p4 G) → (¬p51 G) → (¬p52 G) → (¬p53 G) → (¬p96 G) → (¬p97 G) → (¬p98 G) → (¬p126 G) → (¬p127 G) → (¬p128 G) → (¬p148 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h348 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p8 G) → (¬p51 G) → (¬p52 G) → (¬p53 G) → (¬p96 G) → (¬p97 G) → (¬p98 G) → (¬p126 G) → (¬p127 G) → (¬p128 G) → (¬p148 G) → (¬p152 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h349 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p4 G) → (¬p54 G) → (¬p55 G) → (¬p99 G) → (¬p100 G) → (¬p129 G) → (¬p130 G) → (¬p149 G) → (¬p153 G) → (¬p156 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=3) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h350 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p9 G) → (¬p54 G) → (¬p55 G) → (¬p99 G) → (¬p100 G) → (¬p129 G) → (¬p130 G) → (¬p149 G) → (¬p153 G) → (¬p156 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 => missing_partner (i:=3) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h351 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p4 G) → (¬p56 G) → (¬p101 G) → (¬p131 G) → (¬p150 G) → (¬p154 G) → (¬p157 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 => missing_partner (i:=3) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h352 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p10 G) → (¬p56 G) → (¬p101 G) → (¬p131 G) → (¬p150 G) → (¬p154 G) → (¬p157 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 => missing_partner (i:=3) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h353 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p4 G) → (¬p151 G) → (¬p155 G) → (¬p158 G) → (¬p160 G) → (¬p161 G) → False :=
  fun v0 v1 v2 v3 v4 v5 => missing_partner (i:=3) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h358 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p7 G) → (¬p62 G) → (¬p63 G) → (¬p64 G) → (¬p65 G) → (¬p107 G) → (¬p108 G) → (¬p109 G) → (¬p110 G) → (¬p137 G) → (¬p138 G) → (¬p139 G) → (¬p140 G) → (¬p152 G) → (¬p153 G) → (¬p154 G) → (¬p155 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=4) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v16,v15,v14,v13,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h360 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p8 G) → (¬p66 G) → (¬p67 G) → (¬p68 G) → (¬p111 G) → (¬p112 G) → (¬p113 G) → (¬p141 G) → (¬p142 G) → (¬p143 G) → (¬p156 G) → (¬p157 G) → (¬p158 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=4) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h362 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p9 G) → (¬p69 G) → (¬p70 G) → (¬p114 G) → (¬p115 G) → (¬p144 G) → (¬p145 G) → (¬p159 G) → (¬p160 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=4) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h364 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬p10 G) → (¬p71 G) → (¬p116 G) → (¬p146 G) → (¬p161 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=4) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h367 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 1 = 1)) → (¬ (G.x 0 + G.y 1 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2
  have equal := G.first_contact (i:=1) (j:=1) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rw [show t=0 by omega]; assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rw [show t=0 by omega]; assumption)
  have equal' : G.x 0+G.y 1=G.x 1+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v2 equal'

theorem h369 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 2 = 1)) → (G.b 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2 v3
  have equal := G.first_contact (i:=1) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rw [show t=0 by omega]; assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 2=G.x 1+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v3 equal'

theorem h370 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 2 = 1)) → (G.a 2 = 1) → (G.a 3 = 1) → (G.b 3 = 1) → (G.b 4 = 1) → (¬ (G.x 1 + G.y 5 = G.x 4 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have equal := G.last_contact (i:=1) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 5=1 := G.bLast
    rcases (show t=3 ∨ t=4 ∨ t=5 by omega) with h|h|h <;> subst t <;> assumption)
  exact v6 equal

theorem h371 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 3 = 1)) → (G.b 1 = 1) → (G.b 2 = 1) → (¬ (G.x 0 + G.y 3 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.first_contact (i:=1) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rw [show t=0 by omega]; assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 3=G.x 1+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v4 equal'

theorem h372 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 3 = 1)) → (G.a 2 = 1) → (G.a 3 = 1) → (G.b 4 = 1) → (¬ (G.x 1 + G.y 5 = G.x 4 + G.y 3)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.last_contact (i:=1) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 5=1 := G.bLast
    rcases (show t=4 ∨ t=5 by omega) with h|h <;> subst t <;> assumption)
  exact v5 equal

theorem h374 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 4 = 1)) → (G.a 2 = 1) → (G.a 3 = 1) → (¬ (G.x 1 + G.y 5 = G.x 4 + G.y 4)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=1) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 5=1 := G.bLast
    rw [show t=5 by omega]; assumption)
  exact v4 equal

theorem h375 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 1 = 1)) → (G.a 1 = 1) → (¬ (G.x 0 + G.y 1 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3
  have equal := G.first_contact (i:=2) (j:=1) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rw [show t=0 by omega]; assumption)
  have equal' : G.x 0+G.y 1=G.x 2+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v3 equal'

theorem h377 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 2 = 1)) → (G.a 1 = 1) → (G.b 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.first_contact (i:=2) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 2=G.x 2+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v4 equal'

theorem h378 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 2 = 1)) → (G.a 3 = 1) → (G.b 3 = 1) → (G.b 4 = 1) → (¬ (G.x 2 + G.y 5 = G.x 4 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.last_contact (i:=2) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 5=1 := G.bLast
    rcases (show t=3 ∨ t=4 ∨ t=5 by omega) with h|h|h <;> subst t <;> assumption)
  exact v5 equal

theorem h379 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 3 = 1)) → (G.a 1 = 1) → (G.b 1 = 1) → (G.b 2 = 1) → (¬ (G.x 0 + G.y 3 = G.x 2 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.first_contact (i:=2) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 3=G.x 2+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v5 equal'

theorem h380 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 3 = 1)) → (G.a 3 = 1) → (G.b 4 = 1) → (¬ (G.x 2 + G.y 5 = G.x 4 + G.y 3)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=2) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 5=1 := G.bLast
    rcases (show t=4 ∨ t=5 by omega) with h|h <;> subst t <;> assumption)
  exact v4 equal

theorem h382 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 4 = 1)) → (G.a 3 = 1) → (¬ (G.x 2 + G.y 5 = G.x 4 + G.y 4)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=2) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 5=1 := G.bLast
    rw [show t=5 by omega]; assumption)
  exact v3 equal

theorem h383 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 1 = 1)) → (G.a 1 = 1) → (G.a 2 = 1) → (¬ (G.x 0 + G.y 1 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.first_contact (i:=3) (j:=1) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rw [show t=0 by omega]; assumption)
  have equal' : G.x 0+G.y 1=G.x 3+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v4 equal'

theorem h385 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 2 = 1)) → (G.a 1 = 1) → (G.a 2 = 1) → (G.b 1 = 1) → (¬ (G.x 0 + G.y 2 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.first_contact (i:=3) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 by omega) with h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 2=G.x 3+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v5 equal'

theorem h386 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 2 = 1)) → (G.b 3 = 1) → (G.b 4 = 1) → (¬ (G.x 3 + G.y 5 = G.x 4 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=3) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 5=1 := G.bLast
    rcases (show t=3 ∨ t=4 ∨ t=5 by omega) with h|h|h <;> subst t <;> assumption)
  exact v4 equal

theorem h387 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 3 = 1)) → (G.a 1 = 1) → (G.a 2 = 1) → (G.b 1 = 1) → (G.b 2 = 1) → (¬ (G.x 0 + G.y 3 = G.x 3 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have equal := G.first_contact (i:=3) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with h|h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 3=G.x 3+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v6 equal'

theorem h388 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 3 = 1)) → (G.b 4 = 1) → (¬ (G.x 3 + G.y 5 = G.x 4 + G.y 3)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=3) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 5=1 := G.bLast
    rcases (show t=4 ∨ t=5 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h390 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 4 = 1)) → (¬ (G.x 3 + G.y 5 = G.x 4 + G.y 4)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=3) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 5=1 := G.bLast
    rw [show t=5 by omega]; assumption)
  exact v2 equal

theorem h408 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p168 G) → (¬p165 G) → False :=
  fun v0 v1 => level_nest (n:=2) v0 v1

theorem h409 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p165 G) → (¬p180 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h410 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p165 G) → (¬p181 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h411 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p171 G) → (¬p168 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h412 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p168 G) → (¬p182 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h413 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p168 G) → (¬p183 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h414 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p174 G) → (¬p171 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h415 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p171 G) → (¬p184 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h416 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p171 G) → (¬p185 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h417 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p177 G) → (¬p174 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h418 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p174 G) → (¬p186 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h419 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p174 G) → (¬p187 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h421 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p177 G) → (¬p188 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h422 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p177 G) → (¬p189 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h425 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p183 G) → (¬p181 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h426 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p181 G) → (¬p192 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h427 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p181 G) → (¬p193 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h428 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p185 G) → (¬p183 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h429 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p183 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h430 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p183 G) → (¬p195 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h431 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p187 G) → (¬p185 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h432 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p185 G) → (¬p196 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h433 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p185 G) → (¬p197 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h434 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p189 G) → (¬p187 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h435 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p187 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h436 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p187 G) → (¬p199 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h438 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p189 G) → (¬p200 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h439 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p189 G) → (¬p201 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h441 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p191 G) → (¬p203 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h442 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p195 G) → (¬p193 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h443 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p193 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h444 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p193 G) → (¬p205 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h445 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p197 G) → (¬p195 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h446 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p195 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h447 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p195 G) → (¬p207 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h448 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p199 G) → (¬p197 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h449 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p197 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h450 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p197 G) → (¬p209 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h451 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p201 G) → (¬p199 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h452 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p199 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h453 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p199 G) → (¬p211 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h455 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p201 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h456 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p201 G) → (¬p213 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h457 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p203 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h458 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p203 G) → (¬p215 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h459 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p207 G) → (¬p205 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h460 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p205 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h461 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p205 G) → (¬p217 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h462 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p209 G) → (¬p207 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h463 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p207 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h464 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p207 G) → (¬p219 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h465 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p211 G) → (¬p209 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h466 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p209 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h467 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p209 G) → (¬p221 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h468 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p213 G) → (¬p211 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h469 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p211 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h470 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p211 G) → (¬p223 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h471 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p215 G) → (¬p213 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h472 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p213 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h473 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p213 G) → (¬p225 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h474 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p215 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h475 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p215 G) → (¬p227 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h476 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p219 G) → (¬p217 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h477 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p217 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h478 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p221 G) → (¬p219 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h479 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p219 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h480 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p223 G) → (¬p221 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h481 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p221 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h482 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p225 G) → (¬p223 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h483 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p223 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h484 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p227 G) → (¬p225 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h485 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p225 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h486 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p227 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h487 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p167 G) → (¬p164 G) → False :=
  fun v0 v1 => level_nest (n:=2) v0 v1

theorem h488 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p164 G) → (¬p234 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h489 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p164 G) → (¬p180 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h490 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p170 G) → (¬p167 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h491 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p167 G) → (¬p235 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h492 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p167 G) → (¬p182 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h493 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p173 G) → (¬p170 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h494 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p170 G) → (¬p236 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h495 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p170 G) → (¬p184 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h497 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p173 G) → (¬p237 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h498 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p173 G) → (¬p186 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h500 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p176 G) → (¬p238 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h501 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p176 G) → (¬p188 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h502 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p178 G) → (¬p239 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h504 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p182 G) → (¬p180 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h505 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p180 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h506 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p180 G) → (¬p192 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h507 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p184 G) → (¬p182 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h508 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p182 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h509 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p182 G) → (¬p194 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h510 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p186 G) → (¬p184 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h511 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p184 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h512 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p184 G) → (¬p196 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h513 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p188 G) → (¬p186 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h514 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p186 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h515 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p186 G) → (¬p198 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h516 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p190 G) → (¬p188 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h517 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p188 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h518 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p188 G) → (¬p200 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h520 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p190 G) → (¬p202 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h521 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p194 G) → (¬p192 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h522 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p192 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h523 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p192 G) → (¬p204 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h524 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p196 G) → (¬p194 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h525 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p194 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h526 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p194 G) → (¬p206 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h527 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p198 G) → (¬p196 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h528 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p196 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h529 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p196 G) → (¬p208 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h530 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p200 G) → (¬p198 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h531 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p198 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h532 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p198 G) → (¬p210 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h533 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p202 G) → (¬p200 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h534 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p200 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h535 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p200 G) → (¬p212 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h536 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p202 G) → (¬p251 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h537 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p202 G) → (¬p214 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h538 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p206 G) → (¬p204 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h539 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p204 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h540 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p204 G) → (¬p216 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h541 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p208 G) → (¬p206 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h542 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p206 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h543 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p206 G) → (¬p218 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h544 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p210 G) → (¬p208 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h545 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p208 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h546 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p208 G) → (¬p220 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h547 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p212 G) → (¬p210 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h548 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p210 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h549 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p210 G) → (¬p222 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h550 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p214 G) → (¬p212 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h551 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p212 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h552 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p212 G) → (¬p224 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h553 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p214 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h554 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p214 G) → (¬p226 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h555 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p218 G) → (¬p216 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h556 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p216 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h557 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p216 G) → (¬p228 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h558 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p220 G) → (¬p218 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h559 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p218 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h560 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p218 G) → (¬p229 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h561 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p222 G) → (¬p220 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h562 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p220 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h563 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p220 G) → (¬p230 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h564 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p224 G) → (¬p222 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h565 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p222 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h566 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p222 G) → (¬p231 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h567 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p226 G) → (¬p224 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h568 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p224 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h569 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p224 G) → (¬p232 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h570 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p226 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=2) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h571 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p226 G) → (¬p233 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=4) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h573 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p228 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h574 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p230 G) → (¬p229 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h575 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p229 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h576 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p231 G) → (¬p230 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h577 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p230 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h578 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p232 G) → (¬p231 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h579 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p231 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h580 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p233 G) → (¬p232 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h581 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p232 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h582 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p233 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=1) (j:=5) (k:=2) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h583 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p235 G) → (¬p234 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h584 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p234 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h585 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p234 G) → (¬p240 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h586 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p236 G) → (¬p235 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h587 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p235 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h588 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p235 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h589 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p237 G) → (¬p236 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h590 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p236 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h591 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p236 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h592 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p238 G) → (¬p237 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h593 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p237 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h594 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p237 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h595 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p239 G) → (¬p238 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h596 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p238 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h597 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p238 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h598 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p239 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=3) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h599 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p239 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=0) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h600 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p241 G) → (¬p240 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h601 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p240 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h602 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p240 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h603 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p242 G) → (¬p241 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h604 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p241 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h605 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p241 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h606 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p243 G) → (¬p242 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h607 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p242 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h608 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p242 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h609 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p244 G) → (¬p243 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h610 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p243 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p243 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h612 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p245 G) → (¬p244 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h613 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p244 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h614 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p244 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=2) (j:=1) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h615 {s : Nat} (G : Grid 5 6 s) (cap : s≤16) :
    (p245 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=2) (j:=1) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case05x06K16

