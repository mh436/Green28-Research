import Case05x07K17Base0

set_option linter.unusedVariables false

set_option maxRecDepth 6000

namespace Green28R16.Case05x07K17

theorem h384 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 2 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=2) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 2≠4) no.1

theorem h386 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 1 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h388 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h390 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h392 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h394 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h396 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 0 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 0) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=0) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h397 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=2) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h398 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 2 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h399 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=4) (l:=1) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h400 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h402 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h404 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h406 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 1 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 1) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=1) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h407 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=3) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h408 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 3 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h410 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h411 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 5 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=5) (k:=4) (l:=2) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h412 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h414 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 2 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 2) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=2) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h415 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=4) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h416 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 4 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=3) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h417 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 5 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=5) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h418 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h419 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=4) (l:=3) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h420 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 3 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 3) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=3) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h421 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 5 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=5) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h422 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 5 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=3) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h423 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=4) (l:=4) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h424 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 4 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 4) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=4) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h425 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 3 = 1) → (G.b 6 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=3) (j:=6) (k:=4) (l:=5) (by decide) (by decide) (by decide) (by decide) v0 v1 v2.symm
  exact (by decide : 4≠3) no.1

theorem h426 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (G.a 4 = 1) → (G.b 5 = 1) → (G.x 3 + G.y 6 = G.x 4 + G.y 5) → False := by
  intro v0 v1 v2
  have no := G.unique (i:=4) (j:=5) (k:=3) (l:=6) (by decide) (by decide) (by decide) (by decide) v0 v1 v2
  exact (by decide : 3≠4) no.1

theorem h430 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p7 G) → (¬p13 G) → (¬p34 G) → (¬p55 G) → (¬p76 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=0) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h432 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p8 G) → (¬p14 G) → (¬p19 G) → (¬p35 G) → (¬p40 G) → (¬p56 G) → (¬p61 G) → (¬p77 G) → (¬p82 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=0) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h434 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p9 G) → (¬p15 G) → (¬p20 G) → (¬p24 G) → (¬p36 G) → (¬p41 G) → (¬p45 G) → (¬p57 G) → (¬p62 G) → (¬p66 G) → (¬p78 G) → (¬p83 G) → (¬p87 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=0) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h436 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p10 G) → (¬p16 G) → (¬p21 G) → (¬p25 G) → (¬p28 G) → (¬p37 G) → (¬p42 G) → (¬p46 G) → (¬p49 G) → (¬p58 G) → (¬p63 G) → (¬p67 G) → (¬p70 G) → (¬p79 G) → (¬p84 G) → (¬p88 G) → (¬p91 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=0) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h438 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p11 G) → (¬p17 G) → (¬p22 G) → (¬p26 G) → (¬p29 G) → (¬p31 G) → (¬p38 G) → (¬p43 G) → (¬p47 G) → (¬p50 G) → (¬p52 G) → (¬p59 G) → (¬p64 G) → (¬p68 G) → (¬p71 G) → (¬p73 G) → (¬p80 G) → (¬p85 G) → (¬p89 G) → (¬p92 G) → (¬p94 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 => missing_partner (i:=0) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h441 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p13 G) → (¬p14 G) → (¬p15 G) → (¬p16 G) → (¬p17 G) → (¬p18 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=1) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h443 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p19 G) → (¬p20 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p97 G) → (¬p118 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h444 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p7 G) → (¬p19 G) → (¬p20 G) → (¬p21 G) → (¬p22 G) → (¬p23 G) → (¬p97 G) → (¬p118 G) → (¬p139 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=1) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h445 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p98 G) → (¬p103 G) → (¬p119 G) → (¬p124 G) → (¬p140 G) → (¬p145 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h446 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p8 G) → (¬p24 G) → (¬p25 G) → (¬p26 G) → (¬p27 G) → (¬p98 G) → (¬p103 G) → (¬p119 G) → (¬p124 G) → (¬p140 G) → (¬p145 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=1) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h447 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p99 G) → (¬p104 G) → (¬p108 G) → (¬p120 G) → (¬p125 G) → (¬p129 G) → (¬p141 G) → (¬p146 G) → (¬p150 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h448 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p9 G) → (¬p28 G) → (¬p29 G) → (¬p30 G) → (¬p99 G) → (¬p104 G) → (¬p108 G) → (¬p120 G) → (¬p125 G) → (¬p129 G) → (¬p141 G) → (¬p146 G) → (¬p150 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=1) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h449 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p31 G) → (¬p32 G) → (¬p100 G) → (¬p105 G) → (¬p109 G) → (¬p112 G) → (¬p121 G) → (¬p126 G) → (¬p130 G) → (¬p133 G) → (¬p142 G) → (¬p147 G) → (¬p151 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=1) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h450 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p10 G) → (¬p31 G) → (¬p32 G) → (¬p100 G) → (¬p105 G) → (¬p109 G) → (¬p112 G) → (¬p121 G) → (¬p126 G) → (¬p130 G) → (¬p133 G) → (¬p142 G) → (¬p147 G) → (¬p151 G) → (¬p154 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=1) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h451 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p33 G) → (¬p101 G) → (¬p106 G) → (¬p110 G) → (¬p113 G) → (¬p115 G) → (¬p122 G) → (¬p127 G) → (¬p131 G) → (¬p134 G) → (¬p136 G) → (¬p143 G) → (¬p148 G) → (¬p152 G) → (¬p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=1) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h452 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p11 G) → (¬p33 G) → (¬p101 G) → (¬p106 G) → (¬p110 G) → (¬p113 G) → (¬p115 G) → (¬p122 G) → (¬p127 G) → (¬p131 G) → (¬p134 G) → (¬p136 G) → (¬p143 G) → (¬p148 G) → (¬p152 G) → (¬p155 G) → (¬p157 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=1) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h453 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p2 G) → (¬p102 G) → (¬p107 G) → (¬p111 G) → (¬p114 G) → (¬p116 G) → (¬p117 G) → (¬p123 G) → (¬p128 G) → (¬p132 G) → (¬p135 G) → (¬p137 G) → (¬p138 G) → (¬p144 G) → (¬p149 G) → (¬p153 G) → (¬p156 G) → (¬p158 G) → (¬p159 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=1) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h455 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p34 G) → (¬p35 G) → (¬p36 G) → (¬p37 G) → (¬p38 G) → (¬p39 G) → (¬p97 G) → (¬p98 G) → (¬p99 G) → (¬p100 G) → (¬p101 G) → (¬p102 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h457 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p40 G) → (¬p41 G) → (¬p42 G) → (¬p43 G) → (¬p44 G) → (¬p103 G) → (¬p104 G) → (¬p105 G) → (¬p106 G) → (¬p107 G) → (¬p160 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h458 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p7 G) → (¬p40 G) → (¬p41 G) → (¬p42 G) → (¬p43 G) → (¬p44 G) → (¬p103 G) → (¬p104 G) → (¬p105 G) → (¬p106 G) → (¬p107 G) → (¬p160 G) → (¬p181 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h459 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p45 G) → (¬p46 G) → (¬p47 G) → (¬p48 G) → (¬p108 G) → (¬p109 G) → (¬p110 G) → (¬p111 G) → (¬p161 G) → (¬p166 G) → (¬p182 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h460 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p8 G) → (¬p45 G) → (¬p46 G) → (¬p47 G) → (¬p48 G) → (¬p108 G) → (¬p109 G) → (¬p110 G) → (¬p111 G) → (¬p161 G) → (¬p166 G) → (¬p182 G) → (¬p187 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h461 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p49 G) → (¬p50 G) → (¬p51 G) → (¬p112 G) → (¬p113 G) → (¬p114 G) → (¬p162 G) → (¬p167 G) → (¬p171 G) → (¬p183 G) → (¬p188 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h462 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p9 G) → (¬p49 G) → (¬p50 G) → (¬p51 G) → (¬p112 G) → (¬p113 G) → (¬p114 G) → (¬p162 G) → (¬p167 G) → (¬p171 G) → (¬p183 G) → (¬p188 G) → (¬p192 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h463 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p52 G) → (¬p53 G) → (¬p115 G) → (¬p116 G) → (¬p163 G) → (¬p168 G) → (¬p172 G) → (¬p175 G) → (¬p184 G) → (¬p189 G) → (¬p193 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h464 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p10 G) → (¬p52 G) → (¬p53 G) → (¬p115 G) → (¬p116 G) → (¬p163 G) → (¬p168 G) → (¬p172 G) → (¬p175 G) → (¬p184 G) → (¬p189 G) → (¬p193 G) → (¬p196 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),True.intro⟩,⟨True.intro,True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h465 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p54 G) → (¬p117 G) → (¬p164 G) → (¬p169 G) → (¬p173 G) → (¬p176 G) → (¬p178 G) → (¬p185 G) → (¬p190 G) → (¬p194 G) → (¬p197 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h466 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p11 G) → (¬p54 G) → (¬p117 G) → (¬p164 G) → (¬p169 G) → (¬p173 G) → (¬p176 G) → (¬p178 G) → (¬p185 G) → (¬p190 G) → (¬p194 G) → (¬p197 G) → (¬p199 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),True.intro⟩,⟨True.intro,True.intro,(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h467 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p3 G) → (¬p165 G) → (¬p170 G) → (¬p174 G) → (¬p177 G) → (¬p179 G) → (¬p180 G) → (¬p186 G) → (¬p191 G) → (¬p195 G) → (¬p198 G) → (¬p200 G) → (¬p201 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=2) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h469 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p55 G) → (¬p56 G) → (¬p57 G) → (¬p58 G) → (¬p59 G) → (¬p60 G) → (¬p118 G) → (¬p119 G) → (¬p120 G) → (¬p121 G) → (¬p122 G) → (¬p123 G) → (¬p160 G) → (¬p161 G) → (¬p162 G) → (¬p163 G) → (¬p164 G) → (¬p165 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 => missing_partner (i:=3) (j:=0) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v18,v17,v16,v15,v14,v13,True.intro,True.intro⟩,⟨v12,v11,v10,v9,v8,v7,True.intro,True.intro⟩,⟨v6,v5,v4,v3,v2,v1,True.intro,True.intro⟩,True.intro⟩

theorem h471 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p61 G) → (¬p62 G) → (¬p63 G) → (¬p64 G) → (¬p65 G) → (¬p124 G) → (¬p125 G) → (¬p126 G) → (¬p127 G) → (¬p128 G) → (¬p166 G) → (¬p167 G) → (¬p168 G) → (¬p169 G) → (¬p170 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h472 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p7 G) → (¬p61 G) → (¬p62 G) → (¬p63 G) → (¬p64 G) → (¬p65 G) → (¬p124 G) → (¬p125 G) → (¬p126 G) → (¬p127 G) → (¬p128 G) → (¬p166 G) → (¬p167 G) → (¬p168 G) → (¬p169 G) → (¬p170 G) → (¬p202 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=3) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v16),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h473 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p66 G) → (¬p67 G) → (¬p68 G) → (¬p69 G) → (¬p129 G) → (¬p130 G) → (¬p131 G) → (¬p132 G) → (¬p171 G) → (¬p172 G) → (¬p173 G) → (¬p174 G) → (¬p203 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h474 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p8 G) → (¬p66 G) → (¬p67 G) → (¬p68 G) → (¬p69 G) → (¬p129 G) → (¬p130 G) → (¬p131 G) → (¬p132 G) → (¬p171 G) → (¬p172 G) → (¬p173 G) → (¬p174 G) → (¬p203 G) → (¬p208 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 => missing_partner (i:=3) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h475 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p70 G) → (¬p71 G) → (¬p72 G) → (¬p133 G) → (¬p134 G) → (¬p135 G) → (¬p175 G) → (¬p176 G) → (¬p177 G) → (¬p204 G) → (¬p209 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=3) (j:=3) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h476 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p9 G) → (¬p70 G) → (¬p71 G) → (¬p72 G) → (¬p133 G) → (¬p134 G) → (¬p135 G) → (¬p175 G) → (¬p176 G) → (¬p177 G) → (¬p204 G) → (¬p209 G) → (¬p213 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=3) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h477 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p73 G) → (¬p74 G) → (¬p136 G) → (¬p137 G) → (¬p178 G) → (¬p179 G) → (¬p205 G) → (¬p210 G) → (¬p214 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=3) (j:=4) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h478 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p10 G) → (¬p73 G) → (¬p74 G) → (¬p136 G) → (¬p137 G) → (¬p178 G) → (¬p179 G) → (¬p205 G) → (¬p210 G) → (¬p214 G) → (¬p217 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 => missing_partner (i:=3) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h479 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p75 G) → (¬p138 G) → (¬p180 G) → (¬p206 G) → (¬p211 G) → (¬p215 G) → (¬p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=3) (j:=5) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h480 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p11 G) → (¬p75 G) → (¬p138 G) → (¬p180 G) → (¬p206 G) → (¬p211 G) → (¬p215 G) → (¬p218 G) → (¬p220 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=3) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h481 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p4 G) → (¬p207 G) → (¬p212 G) → (¬p216 G) → (¬p219 G) → (¬p221 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 => missing_partner (i:=3) (j:=6) G (by decide) (by decide) (Or.inl v0) ⟨⟨True.intro,(Ne.symm v6),(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h486 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p7 G) → (¬p82 G) → (¬p83 G) → (¬p84 G) → (¬p85 G) → (¬p86 G) → (¬p145 G) → (¬p146 G) → (¬p147 G) → (¬p148 G) → (¬p149 G) → (¬p187 G) → (¬p188 G) → (¬p189 G) → (¬p190 G) → (¬p191 G) → (¬p208 G) → (¬p209 G) → (¬p210 G) → (¬p211 G) → (¬p212 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 => missing_partner (i:=4) (j:=1) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v20,v19,v18,v17,v16,True.intro,True.intro,True.intro⟩,⟨v15,v14,v13,v12,v11,True.intro,True.intro,True.intro⟩,⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro⟩,⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h488 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p8 G) → (¬p87 G) → (¬p88 G) → (¬p89 G) → (¬p90 G) → (¬p150 G) → (¬p151 G) → (¬p152 G) → (¬p153 G) → (¬p192 G) → (¬p193 G) → (¬p194 G) → (¬p195 G) → (¬p213 G) → (¬p214 G) → (¬p215 G) → (¬p216 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 => missing_partner (i:=4) (j:=2) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v16,v15,v14,v13,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,v9,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,v6,v5,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h490 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p9 G) → (¬p91 G) → (¬p92 G) → (¬p93 G) → (¬p154 G) → (¬p155 G) → (¬p156 G) → (¬p196 G) → (¬p197 G) → (¬p198 G) → (¬p217 G) → (¬p218 G) → (¬p219 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 => missing_partner (i:=4) (j:=3) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v12,v11,v10,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v9,v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,v4,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h492 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p10 G) → (¬p94 G) → (¬p95 G) → (¬p157 G) → (¬p158 G) → (¬p199 G) → (¬p200 G) → (¬p220 G) → (¬p221 G) → False :=
  fun v0 v1 v2 v3 v4 v5 v6 v7 v8 => missing_partner (i:=4) (j:=4) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v8,v7,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v6,v5,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h494 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬p11 G) → (¬p96 G) → (¬p159 G) → (¬p201 G) → (¬p222 G) → False :=
  fun v0 v1 v2 v3 v4 => missing_partner (i:=4) (j:=5) G (by decide) (by decide) (Or.inr v0) ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v4,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v3,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,⟨v1,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,True.intro⟩

theorem h497 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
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

theorem h499 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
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

theorem h501 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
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

theorem h502 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 3 = 1)) → (G.a 2 = 1) → (G.a 3 = 1) → (G.b 4 = 1) → (G.b 5 = 1) → (¬ (G.x 1 + G.y 6 = G.x 4 + G.y 3)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have equal := G.last_contact (i:=1) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=4 ∨ t=5 ∨ t=6 by omega) with h|h|h <;> subst t <;> assumption)
  exact v6 equal

theorem h503 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 4 = 1)) → (G.b 1 = 1) → (G.b 2 = 1) → (G.b 3 = 1) → (¬ (G.x 0 + G.y 4 = G.x 1 + G.y 0)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.first_contact (i:=1) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht
    have ed : G.a 0=1 := G.aZero
    rw [show t=0 by omega]; assumption) (by
    intro t ht
    have ed : G.b 0=1 := G.bZero
    rcases (show t=0 ∨ t=1 ∨ t=2 ∨ t=3 by omega) with h|h|h|h <;> subst t <;> assumption)
  have equal' : G.x 0+G.y 4=G.x 1+G.y 0 := by rw [G.xZero,G.yZero,Nat.zero_add,Nat.add_zero,equal]
  exact v5 equal'

theorem h504 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 4 = 1)) → (G.a 2 = 1) → (G.a 3 = 1) → (G.b 5 = 1) → (¬ (G.x 1 + G.y 6 = G.x 4 + G.y 4)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.last_contact (i:=1) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=5 ∨ t=6 by omega) with h|h <;> subst t <;> assumption)
  exact v5 equal

theorem h506 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 1 = 1)) → (¬ (G.b 5 = 1)) → (G.a 2 = 1) → (G.a 3 = 1) → (¬ (G.x 1 + G.y 6 = G.x 4 + G.y 5)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=1) (j:=5) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=2 ∨ t=3 ∨ t=4 by omega) with h|h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rw [show t=6 by omega]; assumption)
  exact v4 equal

theorem h507 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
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

theorem h509 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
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

theorem h510 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 2 = 1)) → (G.a 3 = 1) → (G.b 3 = 1) → (G.b 4 = 1) → (G.b 5 = 1) → (¬ (G.x 2 + G.y 6 = G.x 4 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5 v6
  have equal := G.last_contact (i:=2) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=3 ∨ t=4 ∨ t=5 ∨ t=6 by omega) with h|h|h|h <;> subst t <;> assumption)
  exact v6 equal

theorem h511 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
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

theorem h512 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 3 = 1)) → (G.a 3 = 1) → (G.b 4 = 1) → (G.b 5 = 1) → (¬ (G.x 2 + G.y 6 = G.x 4 + G.y 3)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.last_contact (i:=2) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=4 ∨ t=5 ∨ t=6 by omega) with h|h|h <;> subst t <;> assumption)
  exact v5 equal

theorem h514 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 4 = 1)) → (G.a 3 = 1) → (G.b 5 = 1) → (¬ (G.x 2 + G.y 6 = G.x 4 + G.y 4)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=2) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=5 ∨ t=6 by omega) with h|h <;> subst t <;> assumption)
  exact v4 equal

theorem h516 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 2 = 1)) → (¬ (G.b 5 = 1)) → (G.a 3 = 1) → (¬ (G.x 2 + G.y 6 = G.x 4 + G.y 5)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=2) (j:=5) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rcases (show t=3 ∨ t=4 by omega) with h|h <;> subst t <;> assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rw [show t=6 by omega]; assumption)
  exact v3 equal

theorem h517 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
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

theorem h520 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 2 = 1)) → (G.b 3 = 1) → (G.b 4 = 1) → (G.b 5 = 1) → (¬ (G.x 3 + G.y 6 = G.x 4 + G.y 2)) → False := by
  intro v0 v1 v2 v3 v4 v5
  have equal := G.last_contact (i:=3) (j:=2) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=3 ∨ t=4 ∨ t=5 ∨ t=6 by omega) with h|h|h|h <;> subst t <;> assumption)
  exact v5 equal

theorem h522 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 3 = 1)) → (G.b 4 = 1) → (G.b 5 = 1) → (¬ (G.x 3 + G.y 6 = G.x 4 + G.y 3)) → False := by
  intro v0 v1 v2 v3 v4
  have equal := G.last_contact (i:=3) (j:=3) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=4 ∨ t=5 ∨ t=6 by omega) with h|h|h <;> subst t <;> assumption)
  exact v4 equal

theorem h524 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 4 = 1)) → (G.b 5 = 1) → (¬ (G.x 3 + G.y 6 = G.x 4 + G.y 4)) → False := by
  intro v0 v1 v2 v3
  have equal := G.last_contact (i:=3) (j:=4) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rcases (show t=5 ∨ t=6 by omega) with h|h <;> subst t <;> assumption)
  exact v3 equal

theorem h526 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (¬ (G.a 3 = 1)) → (¬ (G.b 5 = 1)) → (¬ (G.x 3 + G.y 6 = G.x 4 + G.y 5)) → False := by
  intro v0 v1 v2
  have equal := G.last_contact (i:=3) (j:=5) (by decide) (by decide) v0 v1 (by
    intro t ht hb
    have ed : G.a 4=1 := G.aLast
    rw [show t=4 by omega]; assumption) (by
    intro t ht hb
    have ed : G.b 6=1 := G.bLast
    rw [show t=6 by omega]; assumption)
  exact v2 equal

theorem h544 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p229 G) → (¬p226 G) → False :=
  fun v0 v1 => level_nest (n:=2) v0 v1

theorem h545 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p226 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h546 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p226 G) → (¬p242 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h547 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p232 G) → (¬p229 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h548 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p229 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h549 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p229 G) → (¬p244 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h550 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p235 G) → (¬p232 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h551 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p232 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h552 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p232 G) → (¬p246 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h554 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p235 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=1) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h555 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p235 G) → (¬p248 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h558 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p238 G) → (¬p250 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h560 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p240 G) → (¬p252 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=1) (k:=0) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h561 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p244 G) → (¬p242 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h562 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p242 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h563 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p242 G) → (¬p254 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h564 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p246 G) → (¬p244 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h565 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p244 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h566 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p244 G) → (¬p256 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h567 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p248 G) → (¬p246 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h568 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p246 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h569 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p246 G) → (¬p258 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h571 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p248 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h572 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p248 G) → (¬p260 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h574 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p250 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h575 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p250 G) → (¬p262 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h576 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p252 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=2) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h577 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p252 G) → (¬p264 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=2) (k:=0) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h578 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p256 G) → (¬p254 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h579 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p254 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h580 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p254 G) → (¬p266 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h581 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p258 G) → (¬p256 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h582 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p256 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h583 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p256 G) → (¬p268 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h584 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p260 G) → (¬p258 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h585 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p258 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h586 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p258 G) → (¬p270 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h587 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p262 G) → (¬p260 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h588 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p260 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h589 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p260 G) → (¬p272 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h590 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p264 G) → (¬p262 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h591 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p262 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h592 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p262 G) → (¬p274 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h594 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p264 G) → (¬p276 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=3) (k:=0) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h595 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p268 G) → (¬p266 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h596 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p266 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h597 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p266 G) → (¬p278 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h598 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p270 G) → (¬p268 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h599 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p268 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h600 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p268 G) → (¬p280 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h601 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p272 G) → (¬p270 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h602 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p270 G) → (¬p281 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h603 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p270 G) → (¬p282 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h604 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p274 G) → (¬p272 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h605 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p272 G) → (¬p283 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h606 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p272 G) → (¬p284 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h607 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p276 G) → (¬p274 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h608 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p274 G) → (¬p285 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h609 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p274 G) → (¬p286 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h610 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p276 G) → (¬p287 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=4) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h611 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p276 G) → (¬p288 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=4) (k:=0) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=4) (j:=5) (by decide) (by decide)) _)) v0 v1

theorem h612 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p280 G) → (¬p278 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h613 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p278 G) → (¬p289 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h614 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p278 G) → (¬p290 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h615 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p282 G) → (¬p280 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h616 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p280 G) → (¬p291 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h617 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p280 G) → (¬p292 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h618 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p284 G) → (¬p282 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h619 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p282 G) → (¬p293 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h620 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p282 G) → (¬p294 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h621 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p286 G) → (¬p284 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h622 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p284 G) → (¬p295 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h623 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p284 G) → (¬p296 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h624 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p288 G) → (¬p286 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h625 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p286 G) → (¬p297 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h626 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p286 G) → (¬p298 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h627 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p288 G) → (¬p299 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=5) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h628 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p288 G) → (¬p300 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=5) (k:=0) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=5) (j:=6) (by decide) (by decide)) _)) v0 v1

theorem h629 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p292 G) → (¬p290 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h630 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p290 G) → (¬p301 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h631 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p294 G) → (¬p292 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h632 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p292 G) → (¬p302 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h633 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p296 G) → (¬p294 G) → False :=
  fun v0 v1 => level_nest (n:=9) v0 v1

theorem h634 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p294 G) → (¬p303 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h635 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p298 G) → (¬p296 G) → False :=
  fun v0 v1 => level_nest (n:=10) v0 v1

theorem h636 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p296 G) → (¬p304 G) → False :=
  fun v0 v1 => level_step (n:=10) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h637 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p300 G) → (¬p298 G) → False :=
  fun v0 v1 => level_nest (n:=11) v0 v1

theorem h638 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p298 G) → (¬p305 G) → False :=
  fun v0 v1 => level_step (n:=11) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h639 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p300 G) → (¬p306 G) → False :=
  fun v0 v1 => level_step (n:=12) (G.strict (i:=0) (j:=6) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h641 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p225 G) → (¬p307 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h642 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p225 G) → (¬p241 G) → False :=
  fun v0 v1 => level_step (n:=2) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h643 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p231 G) → (¬p228 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h644 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p228 G) → (¬p308 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h645 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p228 G) → (¬p243 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h646 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p234 G) → (¬p231 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h647 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p231 G) → (¬p309 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h648 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p231 G) → (¬p245 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h650 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p234 G) → (¬p310 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h651 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p234 G) → (¬p247 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h652 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p239 G) → (¬p237 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h653 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p237 G) → (¬p311 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h654 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p237 G) → (¬p249 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=0) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=0) (j:=1) (by decide) (by decide)) _)) v0 v1

theorem h655 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p239 G) → (¬p312 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=0) (k:=2) (l:=0) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h657 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p243 G) → (¬p241 G) → False :=
  fun v0 v1 => level_nest (n:=3) v0 v1

theorem h658 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p241 G) → (¬p313 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h659 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p241 G) → (¬p253 G) → False :=
  fun v0 v1 => level_step (n:=3) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h660 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p245 G) → (¬p243 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h661 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p243 G) → (¬p314 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h662 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p243 G) → (¬p255 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h663 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p247 G) → (¬p245 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h664 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p245 G) → (¬p315 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h665 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p245 G) → (¬p257 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h666 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p249 G) → (¬p247 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h667 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p247 G) → (¬p316 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h668 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p247 G) → (¬p259 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h669 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p251 G) → (¬p249 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h670 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p249 G) → (¬p317 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h671 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p249 G) → (¬p261 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h672 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p251 G) → (¬p318 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h673 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p251 G) → (¬p263 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=1) (k:=1) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h674 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p255 G) → (¬p253 G) → False :=
  fun v0 v1 => level_nest (n:=4) v0 v1

theorem h675 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p253 G) → (¬p319 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h676 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p253 G) → (¬p265 G) → False :=
  fun v0 v1 => level_step (n:=4) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h677 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p257 G) → (¬p255 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h678 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p255 G) → (¬p320 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h679 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p255 G) → (¬p267 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h680 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p259 G) → (¬p257 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h681 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p257 G) → (¬p321 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h682 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p257 G) → (¬p269 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h683 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p261 G) → (¬p259 G) → False :=
  fun v0 v1 => level_nest (n:=7) v0 v1

theorem h684 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p259 G) → (¬p322 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h685 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p259 G) → (¬p271 G) → False :=
  fun v0 v1 => level_step (n:=7) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h686 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p263 G) → (¬p261 G) → False :=
  fun v0 v1 => level_nest (n:=8) v0 v1

theorem h687 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p261 G) → (¬p323 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h688 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p261 G) → (¬p273 G) → False :=
  fun v0 v1 => level_step (n:=8) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h689 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p263 G) → (¬p324 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=2) (l:=2) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h690 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p263 G) → (¬p275 G) → False :=
  fun v0 v1 => level_step (n:=9) (G.strict (i:=1) (j:=2) (k:=1) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=2) (j:=3) (by decide) (by decide)) _)) v0 v1

theorem h691 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p267 G) → (¬p265 G) → False :=
  fun v0 v1 => level_nest (n:=5) v0 v1

theorem h692 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p265 G) → (¬p325 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h693 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p265 G) → (¬p277 G) → False :=
  fun v0 v1 => level_step (n:=5) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

theorem h694 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p269 G) → (¬p267 G) → False :=
  fun v0 v1 => level_nest (n:=6) v0 v1

theorem h695 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p267 G) → (¬p326 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_right (G.xStrict (i:=1) (j:=2) (by decide) (by decide)) _)) v0 v1

theorem h696 {s : Nat} (G : Grid 5 7 s) (cap : s≤17) :
    (p267 G) → (¬p279 G) → False :=
  fun v0 v1 => level_step (n:=6) (G.strict (i:=1) (j:=3) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (Nat.add_lt_add_left (G.yStrict (i:=3) (j:=4) (by decide) (by decide)) _)) v0 v1

end Green28R16.Case05x07K17

