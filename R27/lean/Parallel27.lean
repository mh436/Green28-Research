import CellMass27

open Green28R16
namespace Green28R27
set_option maxRecDepth 4096

theorem mass_3_11_3137 {s} (G : Grid 3 11 s) (H : Mass G)
    (v0 : G.x 0+G.y 1=G.x 1+G.y 0)
    (v1 : G.x 0+G.y 3=G.x 2+G.y 1)
    (v2 : ¬(G.x 0+G.y 3=G.x 1+G.y 0))
    (v3 : ¬(G.x 0+G.y 3=G.x 1+G.y 1))
    (v4 : ¬(G.x 0+G.y 3=G.x 1+G.y 2))
    (v5 : G.x 0+G.y 9=G.x 2+G.y 6)
    (v6 : ¬(G.x 1+G.y 7=G.x 2+G.y 6))
    (v7 : ¬(G.x 1+G.y 8=G.x 2+G.y 6))
    (v8 : ¬(G.x 1+G.y 9=G.x 2+G.y 6))
    (v9 : ¬(G.x 1+G.y 10=G.x 2+G.y 6))
    (v10 : G.x 1+G.y 10=G.x 2+G.y 9)
    (v11 : G.x 0+G.y 8=G.x 1+G.y 6)
    (v12 : ¬(G.x 0+G.y 8=G.x 2+G.y 0))
    (v13 : ¬(G.x 0+G.y 8=G.x 2+G.y 1))
    (v14 : ¬(G.x 0+G.y 8=G.x 2+G.y 2))
    (v15 : ¬(G.x 0+G.y 8=G.x 2+G.y 3))
    (v16 : ¬(G.x 0+G.y 8=G.x 2+G.y 4))
    (v17 : ¬(G.x 0+G.y 8=G.x 2+G.y 5))
    (v18 : ¬(G.x 0+G.y 8=G.x 2+G.y 6))
    (v19 : ¬(G.x 0+G.y 8=G.x 2+G.y 7))
    (v20 : G.x 1+G.y 9=G.x 2+G.y 8)
    (v21 : ¬(G.x 0+G.y 9=G.x 2+G.y 8))
    (v22 : ¬(G.x 0+G.y 10=G.x 2+G.y 8))
    (v23 : G.x 0+G.y 2=G.x 1+G.y 1)
    (v24 : ¬(G.x 0+G.y 2=G.x 2+G.y 0))
    (v25 : ¬(G.x 0+G.y 2=G.x 2+G.y 1))
    (v26 : G.x 1+G.y 3=G.x 2+G.y 2)
    (v27 : G.x 0+G.y 5=G.x 2+G.y 2) : False := by
  have e0:=H.pair (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v0,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e1:=H.pair (i:=0) (j:=3) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v1.symm,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e2:=H.pair (i:=2) (j:=6) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v5,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v9,v8,v7,v6,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e3:=H.pair (i:=1) (j:=10) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v10.symm,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e4:=H.pair (i:=0) (j:=8) (k:=1) (l:=6) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v11.symm,
    ⟨⟨True.intro,True.intro,True.intro,(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e5:=H.pair (i:=2) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v20,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v22,v21,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e6:=H.pair (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v23.symm,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v25),(Ne.symm v24),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have strict:=H.strict (i:=2) (j:=2) (k:=1) (l:=3) (m:=0) (n:=5)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v26 v27
  have aend : G.a 2=1:=G.aLast
  have bend : G.b 10=1:=G.bLast
  simp only [G.aZero,G.bZero,aend,bend,one_mul,mul_one] at e0 e1 e2 e3 e4 e5 e6 strict
  have eq:=parallel_cancel (G.aPos (i:=1) (by decide)) e4 e5
  have same : G.b 3=G.b 1:=by linarith only [eq,e0,e1,e2,e3]
  rw [same] at strict
  exact (ne_of_lt strict) e6

theorem mass_3_11_3138 {s} (G : Grid 3 11 s) (H : Mass G)
    (v0 : G.x 1+G.y 10=G.x 2+G.y 9)
    (v1 : G.x 0+G.y 9=G.x 2+G.y 7)
    (v2 : ¬(G.x 1+G.y 8=G.x 2+G.y 7))
    (v3 : ¬(G.x 1+G.y 9=G.x 2+G.y 7))
    (v4 : ¬(G.x 1+G.y 10=G.x 2+G.y 7))
    (v5 : G.x 0+G.y 4=G.x 2+G.y 1)
    (v6 : ¬(G.x 0+G.y 4=G.x 1+G.y 0))
    (v7 : ¬(G.x 0+G.y 4=G.x 1+G.y 1))
    (v8 : ¬(G.x 0+G.y 4=G.x 1+G.y 2))
    (v9 : ¬(G.x 0+G.y 4=G.x 1+G.y 3))
    (v10 : G.x 0+G.y 1=G.x 1+G.y 0)
    (v11 : G.x 1+G.y 4=G.x 2+G.y 2)
    (v12 : ¬(G.x 0+G.y 3=G.x 2+G.y 2))
    (v13 : ¬(G.x 0+G.y 4=G.x 2+G.y 2))
    (v14 : ¬(G.x 0+G.y 5=G.x 2+G.y 2))
    (v15 : ¬(G.x 0+G.y 6=G.x 2+G.y 2))
    (v16 : ¬(G.x 0+G.y 7=G.x 2+G.y 2))
    (v17 : ¬(G.x 0+G.y 8=G.x 2+G.y 2))
    (v18 : ¬(G.x 0+G.y 9=G.x 2+G.y 2))
    (v19 : ¬(G.x 0+G.y 10=G.x 2+G.y 2))
    (v20 : G.x 0+G.y 2=G.x 1+G.y 1)
    (v21 : ¬(G.x 0+G.y 2=G.x 2+G.y 0))
    (v22 : ¬(G.x 0+G.y 2=G.x 2+G.y 1))
    (v23 : G.x 1+G.y 9=G.x 2+G.y 8)
    (v24 : ¬(G.x 0+G.y 9=G.x 2+G.y 8))
    (v25 : ¬(G.x 0+G.y 10=G.x 2+G.y 8))
    (v26 : G.x 0+G.y 8=G.x 1+G.y 7)
    (v27 : G.x 0+G.y 8=G.x 2+G.y 5) : False := by
  have e0:=H.pair (i:=1) (j:=10) (k:=2) (l:=9) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v0.symm,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e1:=H.pair (i:=2) (j:=7) (k:=0) (l:=9) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v1,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v4,v3,v2,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e2:=H.pair (i:=0) (j:=4) (k:=2) (l:=1) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v5.symm,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e3:=H.pair (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v10,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e4:=H.pair (i:=2) (j:=2) (k:=1) (l:=4) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v11,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v19,v18,v17,v16,v15,v14,v13,v12,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e5:=H.pair (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v20.symm,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v22),(Ne.symm v21),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e6:=H.pair (i:=2) (j:=8) (k:=1) (l:=9) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v23,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v25,v24,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have strict:=H.strict (i:=0) (j:=8) (k:=1) (l:=7) (m:=2) (n:=5)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v26.symm v27.symm
  have aend : G.a 2=1:=G.aLast
  have bend : G.b 10=1:=G.bLast
  simp only [G.aZero,G.bZero,aend,bend,one_mul,mul_one] at e0 e1 e2 e3 e4 e5 e6 strict
  have eq:=parallel_cancel (G.aPos (i:=1) (by decide)) e4 e5
  have same : G.b 7=G.b 9:=by linarith only [eq,e0,e1,e2,e3]
  rw [same] at strict
  exact (ne_of_lt strict) e6

theorem mass_4_8_5220 {s} (G : Grid 4 8 s)
    (v0 : G.a 3=1)
    (v1 : G.b 7=1)
    (v2 : ¬(G.a 2=1))
    (v3 : ¬(G.b 6=1))
    (v4 : G.x 1+G.y 7=G.x 3+G.y 5)
    (v5 : G.x 1+G.y 6=G.x 2+G.y 5)
    (v6 : ¬(G.x 1+G.y 7=G.x 2+G.y 0))
    (v7 : ¬(G.x 1+G.y 7=G.x 2+G.y 1))
    (v8 : ¬(G.x 1+G.y 7=G.x 2+G.y 2))
    (v9 : ¬(G.x 1+G.y 7=G.x 2+G.y 3))
    (v10 : ¬(G.x 1+G.y 7=G.x 2+G.y 4))
    (v11 : ¬(G.x 1+G.y 7=G.x 2+G.y 5))
    (v12 : ¬(G.x 1+G.y 7=G.x 2+G.y 6))
    (_v13 : ¬(G.x 1+G.y 7=G.x 3+G.y 0))
    (_v14 : ¬(G.x 1+G.y 7=G.x 3+G.y 1))
    (_v15 : ¬(G.x 1+G.y 7=G.x 3+G.y 2))
    (_v16 : ¬(G.x 1+G.y 7=G.x 3+G.y 3))
    (_v17 : ¬(G.x 1+G.y 7=G.x 3+G.y 4))
    (_v18 : ¬(G.x 1+G.y 7=G.x 3+G.y 6))
    (v19 : ¬(G.x 0+G.y 7=G.x 1+G.y 6))
    (_v20 : ¬(G.x 1+G.y 6=G.x 2+G.y 0))
    (_v21 : ¬(G.x 1+G.y 6=G.x 2+G.y 1))
    (_v22 : ¬(G.x 1+G.y 6=G.x 2+G.y 2))
    (_v23 : ¬(G.x 1+G.y 6=G.x 2+G.y 3))
    (_v24 : ¬(G.x 1+G.y 6=G.x 2+G.y 4))
    (v25 : ¬(G.x 1+G.y 6=G.x 3+G.y 0))
    (v26 : ¬(G.x 1+G.y 6=G.x 3+G.y 1))
    (v27 : ¬(G.x 1+G.y 6=G.x 3+G.y 2))
    (v28 : ¬(G.x 1+G.y 6=G.x 3+G.y 3))
    (v29 : ¬(G.x 1+G.y 6=G.x 3+G.y 4))
    (v30 : ¬(G.x 1+G.y 6=G.x 3+G.y 5)) : False := by
  exact G.two (i:=1) (j:=5) (k:=3) (l:=7) (u:=2) (v:=6) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (by decide) (by decide) v4.symm v5.symm
    (only_from_excluded (i:=1) (j:=7) (other:=3) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,(Ne.symm v12),(Ne.symm v11),(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)
    (only_from_excluded (i:=1) (j:=6) (other:=2) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,(Ne.symm v30),(Ne.symm v29),(Ne.symm v28),(Ne.symm v27),(Ne.symm v26),(Ne.symm v25),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v19,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)

theorem mass_4_8_5244 {s} (G : Grid 4 8 s)
    (v0 : G.a 0=1)
    (v1 : G.b 0=1)
    (v2 : ¬(G.a 2=1))
    (v3 : ¬(G.b 2=1))
    (v4 : G.x 0+G.y 1=G.x 1+G.y 0)
    (v5 : G.x 1+G.y 2=G.x 2+G.y 1)
    (_v6 : ¬(G.x 0+G.y 2=G.x 1+G.y 0))
    (_v7 : ¬(G.x 0+G.y 3=G.x 1+G.y 0))
    (_v8 : ¬(G.x 0+G.y 4=G.x 1+G.y 0))
    (_v9 : ¬(G.x 0+G.y 5=G.x 1+G.y 0))
    (_v10 : ¬(G.x 0+G.y 6=G.x 1+G.y 0))
    (_v11 : ¬(G.x 0+G.y 7=G.x 1+G.y 0))
    (v12 : ¬(G.x 0+G.y 3=G.x 1+G.y 2))
    (v13 : ¬(G.x 0+G.y 4=G.x 1+G.y 2))
    (v14 : ¬(G.x 0+G.y 5=G.x 1+G.y 2))
    (v15 : ¬(G.x 0+G.y 6=G.x 1+G.y 2))
    (v16 : ¬(G.x 0+G.y 7=G.x 1+G.y 2))
    (_v17 : ¬(G.x 1+G.y 2=G.x 2+G.y 0))
    (v18 : ¬(G.x 1+G.y 2=G.x 3+G.y 0))
    (v19 : ¬(G.x 1+G.y 2=G.x 3+G.y 1)) : False := by
  exact G.two (i:=1) (j:=1) (k:=0) (l:=0) (u:=2) (v:=2) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (by decide) (by decide) v4 v5.symm
    (only_from_excluded (i:=1) (j:=0) (other:=0) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)
    (only_from_excluded (i:=1) (j:=2) (other:=2) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v19),(Ne.symm v18),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v16,v15,v14,v13,v12,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)

theorem mass_4_8_5443 {s} (G : Grid 4 8 s)
    (v0 : G.a 3=1)
    (v1 : G.b 7=1)
    (v2 : ¬(G.a 1=1))
    (v3 : ¬(G.b 4=1))
    (v4 : G.x 2+G.y 7=G.x 3+G.y 6)
    (v5 : G.x 1+G.y 6=G.x 2+G.y 4)
    (_v6 : ¬(G.x 2+G.y 7=G.x 3+G.y 0))
    (_v7 : ¬(G.x 2+G.y 7=G.x 3+G.y 1))
    (_v8 : ¬(G.x 2+G.y 7=G.x 3+G.y 2))
    (_v9 : ¬(G.x 2+G.y 7=G.x 3+G.y 3))
    (_v10 : ¬(G.x 2+G.y 7=G.x 3+G.y 4))
    (_v11 : ¬(G.x 2+G.y 7=G.x 3+G.y 5))
    (v12 : ¬(G.x 0+G.y 5=G.x 2+G.y 4))
    (v13 : ¬(G.x 0+G.y 6=G.x 2+G.y 4))
    (v14 : ¬(G.x 0+G.y 7=G.x 2+G.y 4))
    (_v15 : ¬(G.x 1+G.y 5=G.x 2+G.y 4))
    (_v16 : ¬(G.x 1+G.y 7=G.x 2+G.y 4))
    (v17 : ¬(G.x 2+G.y 4=G.x 3+G.y 0))
    (v18 : ¬(G.x 2+G.y 4=G.x 3+G.y 1))
    (v19 : ¬(G.x 2+G.y 4=G.x 3+G.y 2))
    (v20 : ¬(G.x 2+G.y 4=G.x 3+G.y 3)) : False := by
  exact G.two (i:=2) (j:=6) (k:=3) (l:=7) (u:=1) (v:=4) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (by decide) (by decide) v4.symm v5
    (only_from_excluded (i:=2) (j:=7) (other:=3) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)
    (only_from_excluded (i:=2) (j:=4) (other:=1) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),(Ne.symm v17),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v14,v13,v12,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)

theorem mass_4_8_5554 {s} (G : Grid 4 8 s)
    (v0 : G.a 0=1)
    (v1 : G.b 0=1)
    (v2 : ¬(G.a 2=1))
    (v3 : ¬(G.b 3=1))
    (v4 : G.x 0+G.y 1=G.x 1+G.y 0)
    (v5 : G.x 1+G.y 3=G.x 2+G.y 1)
    (_v6 : ¬(G.x 0+G.y 2=G.x 1+G.y 0))
    (_v7 : ¬(G.x 0+G.y 3=G.x 1+G.y 0))
    (_v8 : ¬(G.x 0+G.y 4=G.x 1+G.y 0))
    (_v9 : ¬(G.x 0+G.y 5=G.x 1+G.y 0))
    (_v10 : ¬(G.x 0+G.y 6=G.x 1+G.y 0))
    (_v11 : ¬(G.x 0+G.y 7=G.x 1+G.y 0))
    (v12 : ¬(G.x 0+G.y 4=G.x 1+G.y 3))
    (v13 : ¬(G.x 0+G.y 5=G.x 1+G.y 3))
    (v14 : ¬(G.x 0+G.y 6=G.x 1+G.y 3))
    (v15 : ¬(G.x 0+G.y 7=G.x 1+G.y 3))
    (_v16 : ¬(G.x 1+G.y 3=G.x 2+G.y 0))
    (_v17 : ¬(G.x 1+G.y 3=G.x 2+G.y 2))
    (v18 : ¬(G.x 1+G.y 3=G.x 3+G.y 0))
    (v19 : ¬(G.x 1+G.y 3=G.x 3+G.y 1))
    (v20 : ¬(G.x 1+G.y 3=G.x 3+G.y 2)) : False := by
  exact G.two (i:=1) (j:=1) (k:=0) (l:=0) (u:=2) (v:=3) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (by decide) (by decide) v4 v5.symm
    (only_from_excluded (i:=1) (j:=0) (other:=0) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)
    (only_from_excluded (i:=1) (j:=3) (other:=2) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v20),(Ne.symm v19),(Ne.symm v18),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v15,v14,v13,v12,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)

theorem mass_4_9_5081 {s} (G : Grid 4 9 s) (H : Mass G)
    (v0 : G.x 0+G.y 5=G.x 2+G.y 3)
    (v1 : ¬(G.x 0+G.y 5=G.x 1+G.y 0))
    (v2 : ¬(G.x 0+G.y 5=G.x 1+G.y 1))
    (v3 : ¬(G.x 0+G.y 5=G.x 1+G.y 2))
    (v4 : ¬(G.x 0+G.y 5=G.x 1+G.y 3))
    (v5 : ¬(G.x 0+G.y 5=G.x 1+G.y 4))
    (v6 : ¬(G.x 0+G.y 5=G.x 3+G.y 0))
    (v7 : ¬(G.x 0+G.y 5=G.x 3+G.y 1))
    (v8 : ¬(G.x 0+G.y 5=G.x 3+G.y 2))
    (v9 : ¬(G.x 0+G.y 5=G.x 3+G.y 3))
    (v10 : ¬(G.x 0+G.y 5=G.x 3+G.y 4))
    (v11 : G.x 2+G.y 7=G.x 3+G.y 5)
    (v12 : ¬(G.x 0+G.y 6=G.x 3+G.y 5))
    (v13 : ¬(G.x 0+G.y 7=G.x 3+G.y 5))
    (v14 : ¬(G.x 0+G.y 8=G.x 3+G.y 5))
    (v15 : ¬(G.x 1+G.y 6=G.x 3+G.y 5))
    (v16 : ¬(G.x 1+G.y 7=G.x 3+G.y 5))
    (v17 : ¬(G.x 1+G.y 8=G.x 3+G.y 5))
    (v18 : G.x 2+G.y 8=G.x 3+G.y 7)
    (v19 : G.x 0+G.y 3=G.x 2+G.y 0)
    (v20 : G.x 1+G.y 2=G.x 2+G.y 0) : False := by
  have e0:=H.pair (i:=0) (j:=5) (k:=2) (l:=3) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v0.symm,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v5),(Ne.symm v4),(Ne.symm v3),(Ne.symm v2),(Ne.symm v1),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e1:=H.pair (i:=3) (j:=5) (k:=2) (l:=7) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v11,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v17,v16,v15,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v14,v13,v12,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e2:=H.pair (i:=2) (j:=8) (k:=3) (l:=7) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v18.symm,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have strict:=H.strict (i:=2) (j:=0) (k:=0) (l:=3) (m:=1) (n:=2)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v19 v20
  have aend : G.a 3=1:=G.aLast
  have bend : G.b 8=1:=G.bLast
  simp only [G.aZero,G.bZero,aend,bend,one_mul,mul_one] at e0 e1 e2 strict
  have eq:=parallel_cancel (G.aPos (i:=2) (by decide)) e0 e1
  linarith only [eq,e2,strict]

theorem mass_4_9_5082 {s} (G : Grid 4 9 s) (H : Mass G)
    (v0 : G.x 1+G.y 5=G.x 3+G.y 3)
    (v1 : ¬(G.x 0+G.y 4=G.x 3+G.y 3))
    (v2 : ¬(G.x 0+G.y 5=G.x 3+G.y 3))
    (v3 : ¬(G.x 0+G.y 6=G.x 3+G.y 3))
    (v4 : ¬(G.x 0+G.y 7=G.x 3+G.y 3))
    (v5 : ¬(G.x 0+G.y 8=G.x 3+G.y 3))
    (v6 : ¬(G.x 2+G.y 4=G.x 3+G.y 3))
    (v7 : ¬(G.x 2+G.y 5=G.x 3+G.y 3))
    (v8 : ¬(G.x 2+G.y 6=G.x 3+G.y 3))
    (v9 : ¬(G.x 2+G.y 7=G.x 3+G.y 3))
    (v10 : ¬(G.x 2+G.y 8=G.x 3+G.y 3))
    (v11 : G.x 0+G.y 3=G.x 1+G.y 1)
    (v12 : ¬(G.x 0+G.y 3=G.x 2+G.y 0))
    (v13 : ¬(G.x 0+G.y 3=G.x 2+G.y 1))
    (v14 : ¬(G.x 0+G.y 3=G.x 2+G.y 2))
    (v15 : ¬(G.x 0+G.y 3=G.x 3+G.y 0))
    (v16 : ¬(G.x 0+G.y 3=G.x 3+G.y 1))
    (v17 : ¬(G.x 0+G.y 3=G.x 3+G.y 2))
    (v18 : G.x 0+G.y 1=G.x 1+G.y 0)
    (v19 : G.x 1+G.y 8=G.x 3+G.y 5)
    (v20 : G.x 1+G.y 8=G.x 2+G.y 6) : False := by
  have e0:=H.pair (i:=3) (j:=3) (k:=1) (l:=5) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v0,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v10,v9,v8,v7,v6,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v5,v4,v3,v2,v1,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e1:=H.pair (i:=0) (j:=3) (k:=1) (l:=1) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v11.symm,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v17),(Ne.symm v16),(Ne.symm v15),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have e2:=H.pair (i:=1) (j:=0) (k:=0) (l:=1) (by decide) (by decide) (by decide) (by decide) (by decide)
    ⟨v18,
    ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩⟩
  have strict:=H.strict (i:=1) (j:=8) (k:=3) (l:=5) (m:=2) (n:=6)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v19.symm v20.symm
  have aend : G.a 3=1:=G.aLast
  have bend : G.b 8=1:=G.bLast
  simp only [G.aZero,G.bZero,aend,bend,one_mul,mul_one] at e0 e1 e2 strict
  have eq:=parallel_cancel (G.aPos (i:=1) (by decide)) e0 e1
  linarith only [eq,e2,strict]

theorem mass_5_6_5499 {s} (G : Grid 5 6 s)
    (v0 : G.a 4=1)
    (v1 : G.b 5=1)
    (v2 : ¬(G.a 3=1))
    (v3 : ¬(G.b 4=1))
    (v4 : G.x 1+G.y 5=G.x 4+G.y 2)
    (v5 : G.x 1+G.y 4=G.x 3+G.y 2)
    (v6 : ¬(G.x 1+G.y 5=G.x 2+G.y 0))
    (v7 : ¬(G.x 1+G.y 5=G.x 2+G.y 1))
    (v8 : ¬(G.x 1+G.y 5=G.x 2+G.y 2))
    (v9 : ¬(G.x 1+G.y 5=G.x 2+G.y 3))
    (v10 : ¬(G.x 1+G.y 5=G.x 2+G.y 4))
    (v11 : ¬(G.x 1+G.y 5=G.x 3+G.y 0))
    (v12 : ¬(G.x 1+G.y 5=G.x 3+G.y 1))
    (v13 : ¬(G.x 1+G.y 5=G.x 3+G.y 2))
    (v14 : ¬(G.x 1+G.y 5=G.x 3+G.y 3))
    (v15 : ¬(G.x 1+G.y 5=G.x 3+G.y 4))
    (_v16 : ¬(G.x 1+G.y 5=G.x 4+G.y 0))
    (_v17 : ¬(G.x 1+G.y 5=G.x 4+G.y 1))
    (_v18 : ¬(G.x 1+G.y 5=G.x 4+G.y 3))
    (_v19 : ¬(G.x 1+G.y 5=G.x 4+G.y 4))
    (v20 : ¬(G.x 0+G.y 5=G.x 1+G.y 4))
    (v21 : ¬(G.x 1+G.y 4=G.x 2+G.y 0))
    (v22 : ¬(G.x 1+G.y 4=G.x 2+G.y 1))
    (v23 : ¬(G.x 1+G.y 4=G.x 2+G.y 2))
    (v24 : ¬(G.x 1+G.y 4=G.x 2+G.y 3))
    (_v25 : ¬(G.x 1+G.y 4=G.x 3+G.y 0))
    (_v26 : ¬(G.x 1+G.y 4=G.x 3+G.y 1))
    (_v27 : ¬(G.x 1+G.y 4=G.x 3+G.y 3))
    (v28 : ¬(G.x 1+G.y 4=G.x 4+G.y 0))
    (v29 : ¬(G.x 1+G.y 4=G.x 4+G.y 1))
    (v30 : ¬(G.x 1+G.y 4=G.x 4+G.y 2))
    (v31 : ¬(G.x 1+G.y 4=G.x 4+G.y 3)) : False := by
  exact G.two (i:=1) (j:=2) (k:=4) (l:=5) (u:=3) (v:=4) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (by decide) (by decide) v4.symm v5.symm
    (only_from_excluded (i:=1) (j:=5) (other:=4) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,(Ne.symm v15),(Ne.symm v14),(Ne.symm v13),(Ne.symm v12),(Ne.symm v11),True.intro⟩,
      ⟨True.intro,(Ne.symm v10),(Ne.symm v9),(Ne.symm v8),(Ne.symm v7),(Ne.symm v6),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)
    (only_from_excluded (i:=1) (j:=4) (other:=3) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,(Ne.symm v31),(Ne.symm v30),(Ne.symm v29),(Ne.symm v28),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,(Ne.symm v24),(Ne.symm v23),(Ne.symm v22),(Ne.symm v21),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v20,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)

theorem mass_5_6_5634 {s} (G : Grid 5 6 s)
    (v0 : G.a 0=1)
    (v1 : G.b 0=1)
    (v2 : ¬(G.a 2=1))
    (v3 : ¬(G.b 2=1))
    (v4 : G.x 0+G.y 1=G.x 1+G.y 0)
    (v5 : G.x 1+G.y 2=G.x 2+G.y 1)
    (_v6 : ¬(G.x 0+G.y 2=G.x 1+G.y 0))
    (_v7 : ¬(G.x 0+G.y 3=G.x 1+G.y 0))
    (_v8 : ¬(G.x 0+G.y 4=G.x 1+G.y 0))
    (_v9 : ¬(G.x 0+G.y 5=G.x 1+G.y 0))
    (v10 : ¬(G.x 0+G.y 3=G.x 1+G.y 2))
    (v11 : ¬(G.x 0+G.y 4=G.x 1+G.y 2))
    (v12 : ¬(G.x 0+G.y 5=G.x 1+G.y 2))
    (_v13 : ¬(G.x 1+G.y 2=G.x 2+G.y 0))
    (v14 : ¬(G.x 1+G.y 2=G.x 3+G.y 0))
    (v15 : ¬(G.x 1+G.y 2=G.x 3+G.y 1))
    (v16 : ¬(G.x 1+G.y 2=G.x 4+G.y 0))
    (v17 : ¬(G.x 1+G.y 2=G.x 4+G.y 1)) : False := by
  exact G.two (i:=1) (j:=1) (k:=0) (l:=0) (u:=2) (v:=2) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (by decide) (by decide) v4 v5.symm
    (only_from_excluded (i:=1) (j:=0) (other:=0) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)
    (only_from_excluded (i:=1) (j:=2) (other:=2) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v17),(Ne.symm v16),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,(Ne.symm v15),(Ne.symm v14),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v12,v11,v10,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)

theorem mass_5_7_7588 {s} (G : Grid 5 7 s)
    (v0 : G.a 0=1)
    (v1 : G.b 0=1)
    (v2 : ¬(G.a 2=1))
    (v3 : ¬(G.b 2=1))
    (v4 : G.x 0+G.y 1=G.x 1+G.y 0)
    (v5 : G.x 1+G.y 2=G.x 2+G.y 1)
    (_v6 : ¬(G.x 0+G.y 2=G.x 1+G.y 0))
    (_v7 : ¬(G.x 0+G.y 3=G.x 1+G.y 0))
    (_v8 : ¬(G.x 0+G.y 4=G.x 1+G.y 0))
    (_v9 : ¬(G.x 0+G.y 5=G.x 1+G.y 0))
    (_v10 : ¬(G.x 0+G.y 6=G.x 1+G.y 0))
    (v11 : ¬(G.x 0+G.y 3=G.x 1+G.y 2))
    (v12 : ¬(G.x 0+G.y 4=G.x 1+G.y 2))
    (v13 : ¬(G.x 0+G.y 5=G.x 1+G.y 2))
    (v14 : ¬(G.x 0+G.y 6=G.x 1+G.y 2))
    (_v15 : ¬(G.x 1+G.y 2=G.x 2+G.y 0))
    (v16 : ¬(G.x 1+G.y 2=G.x 3+G.y 0))
    (v17 : ¬(G.x 1+G.y 2=G.x 3+G.y 1))
    (v18 : ¬(G.x 1+G.y 2=G.x 4+G.y 0))
    (v19 : ¬(G.x 1+G.y 2=G.x 4+G.y 1)) : False := by
  exact G.two (i:=1) (j:=1) (k:=0) (l:=0) (u:=2) (v:=2) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) v0 v1 v2 v3 (by decide) (by decide) v4 v5.symm
    (only_from_excluded (i:=1) (j:=0) (other:=0) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)
    (only_from_excluded (i:=1) (j:=2) (other:=2) G (by decide) (by decide)
      ⟨⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v19),(Ne.symm v18),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,(Ne.symm v17),(Ne.symm v16),True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro,True.intro⟩,
      ⟨v14,v13,v12,v11,True.intro,True.intro,True.intro,True.intro⟩,
      True.intro⟩)

end Green28R27

