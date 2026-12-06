import Candidates
import LocalTable

namespace Green28R18.Core3
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

private def data : Params := ⟨1,1,-1,1,-1,2⟩
private def recorded : List Tile := [
  ⟨.zero,.zero,.zero,.zero,.zero⟩,
  ⟨.zero,.zero,.zero,.zero,.one⟩,
  ⟨.zero,.zero,.zero,.one,.zero⟩,
  ⟨.zero,.zero,.zero,.u,.v⟩,
  ⟨.zero,.zero,.zero,.v,.u⟩,
  ⟨.zero,.zero,.one,.zero,.zero⟩,
  ⟨.zero,.zero,.u,.zero,.v⟩,
  ⟨.zero,.zero,.u,.v,.zero⟩,
  ⟨.zero,.zero,.v,.zero,.u⟩,
  ⟨.zero,.zero,.v,.u,.zero⟩,
  ⟨.zero,.zero,.v,.v,.w⟩,
  ⟨.zero,.zero,.v,.w,.v⟩,
  ⟨.zero,.zero,.w,.v,.v⟩,
  ⟨.zero,.one,.zero,.zero,.zero⟩,
  ⟨.zero,.u,.zero,.zero,.v⟩,
  ⟨.zero,.u,.zero,.v,.zero⟩,
  ⟨.zero,.u,.v,.zero,.zero⟩,
  ⟨.zero,.v,.zero,.zero,.u⟩,
  ⟨.zero,.v,.zero,.u,.zero⟩,
  ⟨.zero,.v,.zero,.v,.w⟩,
  ⟨.zero,.v,.zero,.w,.v⟩,
  ⟨.zero,.v,.u,.zero,.zero⟩,
  ⟨.zero,.v,.v,.zero,.w⟩,
  ⟨.zero,.v,.v,.w,.zero⟩,
  ⟨.zero,.v,.w,.zero,.v⟩,
  ⟨.zero,.v,.w,.v,.zero⟩,
  ⟨.zero,.w,.zero,.v,.v⟩,
  ⟨.zero,.w,.v,.zero,.v⟩,
  ⟨.zero,.w,.v,.v,.zero⟩,
  ⟨.one,.zero,.zero,.zero,.v⟩,
  ⟨.one,.zero,.zero,.v,.zero⟩,
  ⟨.one,.zero,.v,.zero,.zero⟩,
  ⟨.one,.v,.zero,.zero,.zero⟩,
  ⟨.u,.zero,.zero,.zero,.u⟩,
  ⟨.u,.zero,.zero,.u,.zero⟩,
  ⟨.u,.zero,.zero,.v,.w⟩,
  ⟨.u,.zero,.zero,.w,.v⟩,
  ⟨.u,.zero,.u,.zero,.zero⟩,
  ⟨.u,.zero,.v,.zero,.w⟩,
  ⟨.u,.zero,.v,.w,.zero⟩,
  ⟨.u,.zero,.w,.zero,.v⟩,
  ⟨.u,.zero,.w,.v,.zero⟩,
  ⟨.u,.u,.zero,.zero,.zero⟩,
  ⟨.u,.v,.zero,.zero,.w⟩,
  ⟨.u,.v,.zero,.w,.zero⟩,
  ⟨.u,.v,.w,.zero,.zero⟩,
  ⟨.u,.w,.zero,.zero,.v⟩,
  ⟨.u,.w,.zero,.v,.zero⟩,
  ⟨.u,.w,.v,.zero,.zero⟩,
  ⟨.v,.zero,.zero,.v,.v⟩,
  ⟨.v,.zero,.v,.zero,.v⟩,
  ⟨.v,.zero,.v,.v,.zero⟩,
  ⟨.v,.v,.zero,.zero,.v⟩,
  ⟨.v,.v,.zero,.v,.zero⟩,
  ⟨.v,.v,.v,.zero,.zero⟩,
  ⟨.w,.zero,.zero,.u,.w⟩,
  ⟨.w,.zero,.zero,.w,.u⟩,
  ⟨.w,.zero,.u,.zero,.w⟩,
  ⟨.w,.zero,.u,.w,.zero⟩,
  ⟨.w,.zero,.v,.w,.w⟩,
  ⟨.w,.zero,.w,.zero,.u⟩,
  ⟨.w,.zero,.w,.u,.zero⟩,
  ⟨.w,.zero,.w,.v,.w⟩,
  ⟨.w,.zero,.w,.w,.v⟩,
  ⟨.w,.u,.zero,.zero,.w⟩,
  ⟨.w,.u,.zero,.w,.zero⟩,
  ⟨.w,.u,.w,.zero,.zero⟩,
  ⟨.w,.v,.zero,.w,.w⟩,
  ⟨.w,.v,.w,.zero,.w⟩,
  ⟨.w,.v,.w,.w,.zero⟩,
  ⟨.w,.w,.zero,.zero,.u⟩,
  ⟨.w,.w,.zero,.u,.zero⟩,
  ⟨.w,.w,.zero,.v,.w⟩,
  ⟨.w,.w,.zero,.w,.v⟩,
  ⟨.w,.w,.u,.zero,.zero⟩,
  ⟨.w,.w,.v,.zero,.w⟩,
  ⟨.w,.w,.v,.w,.zero⟩,
  ⟨.w,.w,.w,.zero,.v⟩,
  ⟨.w,.w,.w,.v,.zero⟩]
private theorem table_exact : data.table=recorded := by decide

/-- Each site uses the same actual coefficient at every occurrence. -/
theorem exclude {u w : ℝ} (alpha : Alphabet u w) (R : Realizes ⟨1,1,-1,1,-1,2⟩ u w) (W : FourWord u w) : False := by
  have _hp:=W.positive
  have _ha:=W.left
  have _hb:=W.right
  have _hd:=W.last
  let e0 : Site := ⟨-3,1,0,0⟩
  have h0 : allowed 31 (W.atSite e0)=true := full_mask _
  let e1 : Site := ⟨-2,0,0,0⟩
  have h1 : allowed 31 (W.atSite e1)=true := full_mask _
  let e2 : Site := ⟨-2,1,-1,0⟩
  have h2 : allowed 31 (W.atSite e2)=true := full_mask _
  let e3 : Site := ⟨-2,1,0,-1⟩
  have h3 : allowed 31 (W.atSite e3)=true := full_mask _
  let e4 : Site := ⟨-2,1,0,0⟩
  have h4 : allowed 31 (W.atSite e4)=true := full_mask _
  let e5 : Site := ⟨-1,-1,0,0⟩
  have h5 : allowed 31 (W.atSite e5)=true := full_mask _
  let e6 : Site := ⟨-1,0,-1,0⟩
  have h6 : allowed 31 (W.atSite e6)=true := full_mask _
  let e7 : Site := ⟨-1,0,0,-1⟩
  have h7 : allowed 31 (W.atSite e7)=true := full_mask _
  let e8 : Site := ⟨-1,0,0,0⟩
  have h8 : allowed 31 (W.atSite e8)=true := full_mask _
  let e9 : Site := ⟨-1,1,-2,0⟩
  have h9 : allowed 31 (W.atSite e9)=true := full_mask _
  let e10 : Site := ⟨-1,1,-1,-1⟩
  have h10 : allowed 31 (W.atSite e10)=true := full_mask _
  let e11 : Site := ⟨-1,1,-1,0⟩
  have h11 : allowed 31 (W.atSite e11)=true := full_mask _
  let e12 : Site := ⟨-1,1,0,-2⟩
  have h12 : allowed 31 (W.atSite e12)=true := full_mask _
  let e13 : Site := ⟨-1,1,0,-1⟩
  have h13 : allowed 31 (W.atSite e13)=true := full_mask _
  let e14 : Site := ⟨-1,1,0,0⟩
  have h14 : allowed 4 (W.atSite e14)=true := by
    have place : W.loc e14=W.a+W.t := by simp only [FourWord.loc,e14];ring
    rw [FourWord.atSite,place,W.atContact]; decide
  let e15 : Site := ⟨0,-2,0,0⟩
  have h15 : allowed 31 (W.atSite e15)=true := full_mask _
  let e16 : Site := ⟨0,-1,-1,0⟩
  have h16 : allowed 31 (W.atSite e16)=true := full_mask _
  let e17 : Site := ⟨0,-1,0,-1⟩
  have h17 : allowed 31 (W.atSite e17)=true := full_mask _
  let e18 : Site := ⟨0,-1,0,0⟩
  have h18 : allowed 31 (W.atSite e18)=true := full_mask _
  let e19 : Site := ⟨0,0,-2,0⟩
  have h19 : allowed 3 (W.atSite e19)=true := by
    have low : W.loc e19<W.t := by dsimp [FourWord.loc,e19];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e20 : Site := ⟨0,0,-1,-1⟩
  have h20 : allowed 3 (W.atSite e20)=true := by
    have low : W.loc e20<W.t := by dsimp [FourWord.loc,e20];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e21 : Site := ⟨0,0,-1,0⟩
  have h21 : allowed 3 (W.atSite e21)=true := by
    have low : W.loc e21<W.t := by dsimp [FourWord.loc,e21];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e22 : Site := ⟨0,0,0,-2⟩
  have h22 : allowed 3 (W.atSite e22)=true := by
    have low : W.loc e22<W.t := by dsimp [FourWord.loc,e22];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e23 : Site := ⟨0,0,0,-1⟩
  have h23 : allowed 3 (W.atSite e23)=true := by
    have low : W.loc e23<W.t := by dsimp [FourWord.loc,e23];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e24 : Site := ⟨0,0,0,0⟩
  have h24 : allowed 8 (W.atSite e24)=true := by
    have place : W.loc e24=W.t := by simp only [FourWord.loc,e24];ring
    rw [FourWord.atSite,place,W.atT]; decide
  let e25 : Site := ⟨0,1,-2,-1⟩
  have h25 : allowed 3 (W.atSite e25)=true := by
    have low : W.loc e25<W.t := by dsimp [FourWord.loc,e25];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e26 : Site := ⟨0,1,-2,0⟩
  have h26 : allowed 3 (W.atSite e26)=true := by
    have low : W.loc e26<W.t := by dsimp [FourWord.loc,e26];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e27 : Site := ⟨0,1,-1,-2⟩
  have h27 : allowed 3 (W.atSite e27)=true := by
    have low : W.loc e27<W.t := by dsimp [FourWord.loc,e27];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e28 : Site := ⟨0,1,-1,-1⟩
  have h28 : allowed 3 (W.atSite e28)=true := by
    have low : W.loc e28<W.t := by dsimp [FourWord.loc,e28];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e29 : Site := ⟨0,1,-1,0⟩
  have h29 : allowed 3 (W.atSite e29)=true := by
    have low : W.loc e29<W.t := by dsimp [FourWord.loc,e29];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e30 : Site := ⟨0,1,0,-3⟩
  have h30 : allowed 3 (W.atSite e30)=true := by
    have low : W.loc e30<W.t := by dsimp [FourWord.loc,e30];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e31 : Site := ⟨0,1,0,-2⟩
  have h31 : allowed 3 (W.atSite e31)=true := by
    have low : W.loc e31<W.t := by dsimp [FourWord.loc,e31];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e32 : Site := ⟨0,1,0,-1⟩
  have h32 : allowed 3 (W.atSite e32)=true := by
    have low : W.loc e32<W.t := by dsimp [FourWord.loc,e32];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  have row0 : W.tile e4∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e4
  have row1 : W.tile e8∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e8
  have row2 : W.tile e11∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e11
  have row3 : W.tile e13∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e13
  have row4 : W.tile e14∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e14
  have row5 : W.tile e18∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e18
  have row6 : W.tile e21∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e21
  have row7 : W.tile e23∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e23
  have row8 : W.tile e24∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e24
  have row9 : W.tile e28∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e28
  have row10 : W.tile e29∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e29
  have row11 : W.tile e31∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e31
  have row12 : W.tile e32∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e32
  have fit1 : fits (⟨4,31,31,31,31⟩:Masks) (W.tile e14)=true :=
    fits_of h14 h4 h8 h11 h13
  have _r1_1 : allowed 29 (W.atSite e4)=true :=
    project row4 fit1 .one 29 (by decide)
  have _r1_2 : allowed 29 (W.atSite e8)=true :=
    project row4 fit1 .u 29 (by decide)
  have _r1_3 : allowed 29 (W.atSite e11)=true :=
    project row4 fit1 .v 29 (by decide)
  have _r1_4 : allowed 29 (W.atSite e13)=true :=
    project row4 fit1 .w 29 (by decide)
  have fit2 : fits (⟨3,31,31,3,3⟩:Masks) (W.tile e21)=true :=
    fits_of h21 h6 h16 h19 h20
  have _r2_1 : allowed 15 (W.atSite e6)=true :=
    project row6 fit2 .one 15 (by decide)
  have _r2_2 : allowed 15 (W.atSite e16)=true :=
    project row6 fit2 .u 15 (by decide)
  have fit3 : fits (⟨3,31,31,3,3⟩:Masks) (W.tile e23)=true :=
    fits_of h23 h7 h17 h20 h22
  have _r3_1 : allowed 15 (W.atSite e7)=true :=
    project row7 fit3 .one 15 (by decide)
  have _r3_2 : allowed 15 (W.atSite e17)=true :=
    project row7 fit3 .u 15 (by decide)
  have fit4 : fits (⟨8,29,31,3,3⟩:Masks) (W.tile e24)=true :=
    fits_of h24 _r1_2 h18 h21 h23
  have _r4_1 : allowed 8 (W.atSite e8)=true :=
    project row8 fit4 .one 8 (by decide)
  have _r4_2 : allowed 8 (W.atSite e18)=true :=
    project row8 fit4 .u 8 (by decide)
  have _r4_3 : allowed 1 (W.atSite e21)=true :=
    project row8 fit4 .v 1 (by decide)
  have _r4_4 : allowed 1 (W.atSite e23)=true :=
    project row8 fit4 .w 1 (by decide)
  have fit5 : fits (⟨3,31,3,3,3⟩:Masks) (W.tile e28)=true :=
    fits_of h28 h10 h20 h25 h27
  have _r5_1 : allowed 11 (W.atSite e10)=true :=
    project row9 fit5 .one 11 (by decide)
  have fit6 : fits (⟨3,29,1,3,3⟩:Masks) (W.tile e29)=true :=
    fits_of h29 _r1_3 _r4_3 h26 h28
  have _r6_1 : allowed 9 (W.atSite e11)=true :=
    project row10 fit6 .one 9 (by decide)
  have fit7 : fits (⟨3,31,3,3,3⟩:Masks) (W.tile e31)=true :=
    fits_of h31 h12 h22 h27 h30
  have _r7_1 : allowed 11 (W.atSite e12)=true :=
    project row11 fit7 .one 11 (by decide)
  have fit8 : fits (⟨3,29,1,3,3⟩:Masks) (W.tile e32)=true :=
    fits_of h32 _r1_4 _r4_4 h28 h31
  have _r8_1 : allowed 9 (W.atSite e13)=true :=
    project row12 fit8 .one 9 (by decide)
  have fit9 : fits (⟨8,31,31,15,15⟩:Masks) (W.tile e8)=true :=
    fits_of _r4_1 h1 h5 _r2_1 _r3_1
  have _r9_1 : allowed 9 (W.atSite e1)=true :=
    project row1 fit9 .one 9 (by decide)
  have _r9_2 : allowed 9 (W.atSite e5)=true :=
    project row1 fit9 .u 9 (by decide)
  have _r9_3 : allowed 9 (W.atSite e6)=true :=
    project row1 fit9 .v 9 (by decide)
  have _r9_4 : allowed 9 (W.atSite e7)=true :=
    project row1 fit9 .w 9 (by decide)
  have fit10 : fits (⟨4,29,8,9,9⟩:Masks) (W.tile e14)=true :=
    fits_of h14 _r1_1 _r4_1 _r6_1 _r8_1
  have _r10_1 : allowed 16 (W.atSite e4)=true :=
    project row4 fit10 .one 16 (by decide)
  have _r10_3 : allowed 1 (W.atSite e11)=true :=
    project row4 fit10 .v 1 (by decide)
  have _r10_4 : allowed 1 (W.atSite e13)=true :=
    project row4 fit10 .w 1 (by decide)
  have fit11 : fits (⟨8,9,31,15,15⟩:Masks) (W.tile e18)=true :=
    fits_of _r4_2 _r9_2 h15 _r2_2 _r3_2
  have _r11_2 : allowed 9 (W.atSite e15)=true :=
    project row5 fit11 .u 9 (by decide)
  have _r11_3 : allowed 9 (W.atSite e16)=true :=
    project row5 fit11 .v 9 (by decide)
  have _r11_4 : allowed 9 (W.atSite e17)=true :=
    project row5 fit11 .w 9 (by decide)
  have fit12 : fits (⟨1,9,9,3,3⟩:Masks) (W.tile e21)=true :=
    fits_of _r4_3 _r9_3 _r11_3 h19 h20
  have _r12_1 : allowed 1 (W.atSite e6)=true :=
    project row6 fit12 .one 1 (by decide)
  have _r12_2 : allowed 1 (W.atSite e16)=true :=
    project row6 fit12 .u 1 (by decide)
  have fit13 : fits (⟨1,9,9,3,3⟩:Masks) (W.tile e23)=true :=
    fits_of _r4_4 _r9_4 _r11_4 h20 h22
  have _r13_1 : allowed 1 (W.atSite e7)=true :=
    project row7 fit13 .one 1 (by decide)
  have _r13_2 : allowed 1 (W.atSite e17)=true :=
    project row7 fit13 .u 1 (by decide)
  have fit14 : fits (⟨3,1,1,3,3⟩:Masks) (W.tile e29)=true :=
    fits_of h29 _r10_3 _r4_3 h26 h28
  have _r14_0 : allowed 1 (W.atSite e29)=true :=
    project row10 fit14 .zero 1 (by decide)
  have fit15 : fits (⟨3,1,1,3,3⟩:Masks) (W.tile e32)=true :=
    fits_of h32 _r10_4 _r4_4 h28 h31
  have _r15_0 : allowed 1 (W.atSite e32)=true :=
    project row12 fit15 .zero 1 (by decide)
  have fit16 : fits (⟨16,31,9,31,31⟩:Masks) (W.tile e4)=true :=
    fits_of _r10_1 h0 _r9_1 h2 h3
  have _r16_1 : allowed 29 (W.atSite e0)=true :=
    project row0 fit16 .one 29 (by decide)
  have _r16_3 : allowed 29 (W.atSite e2)=true :=
    project row0 fit16 .v 29 (by decide)
  have _r16_4 : allowed 29 (W.atSite e3)=true :=
    project row0 fit16 .w 29 (by decide)
  have fit17 : fits (⟨8,9,9,1,1⟩:Masks) (W.tile e8)=true :=
    fits_of _r4_1 _r9_1 _r9_2 _r12_1 _r13_1
  have _r17_1 : allowed 8 (W.atSite e1)=true :=
    project row1 fit17 .one 8 (by decide)
  have _r17_2 : allowed 8 (W.atSite e5)=true :=
    project row1 fit17 .u 8 (by decide)
  have fit18 : fits (⟨1,29,1,11,11⟩:Masks) (W.tile e13)=true :=
    fits_of _r10_4 _r16_4 _r13_1 _r5_1 _r7_1
  have _r18_1 : allowed 21 (W.atSite e3)=true :=
    project row3 fit18 .one 21 (by decide)
  have fit19 : fits (⟨8,8,9,1,1⟩:Masks) (W.tile e18)=true :=
    fits_of _r4_2 _r17_2 _r11_2 _r12_2 _r13_2
  have _r19_2 : allowed 8 (W.atSite e15)=true :=
    project row5 fit19 .u 8 (by decide)
  have fit20 : fits (⟨16,29,8,29,21⟩:Masks) (W.tile e4)=true :=
    fits_of _r10_1 _r16_1 _r17_1 _r16_3 _r18_1
  have _r20_1 : allowed 17 (W.atSite e0)=true :=
    project row0 fit20 .one 17 (by decide)
  have _r20_3 : allowed 17 (W.atSite e2)=true :=
    project row0 fit20 .v 17 (by decide)
  have _r20_4 : allowed 17 (W.atSite e3)=true :=
    project row0 fit20 .w 17 (by decide)
  have fit21 : fits (⟨1,17,1,31,11⟩:Masks) (W.tile e11)=true :=
    fits_of _r10_3 _r20_3 _r12_1 h9 _r5_1
  have _r21_3 : allowed 15 (W.atSite e9)=true :=
    project row2 fit21 .v 15 (by decide)
  rcases split_mask _r20_1 1 16 (by decide) with branch22|branch22
  ·
    have fit23 : fits (⟨16,1,8,17,17⟩:Masks) (W.tile e4)=true :=
      fits_of _r10_1 branch22 _r17_1 _r20_3 _r20_4
    have _r23_3 : allowed 16 (W.atSite e2)=true :=
      project row0 fit23 .v 16 (by decide)
    have _r23_4 : allowed 16 (W.atSite e3)=true :=
      project row0 fit23 .w 16 (by decide)
    have fit24 : fits (⟨1,16,1,15,11⟩:Masks) (W.tile e11)=true :=
      fits_of _r10_3 _r23_3 _r12_1 _r21_3 _r5_1
    have _r24_3 : allowed 8 (W.atSite e9)=true :=
      project row2 fit24 .v 8 (by decide)
    have _r24_4 : allowed 8 (W.atSite e10)=true :=
      project row2 fit24 .w 8 (by decide)
    have fit25 : fits (⟨1,16,1,8,11⟩:Masks) (W.tile e13)=true :=
      fits_of _r10_4 _r23_4 _r13_1 _r24_4 _r7_1
    have _r25_4 : allowed 8 (W.atSite e12)=true :=
      project row3 fit25 .w 8 (by decide)
    have fit26 : fits (⟨3,8,3,3,3⟩:Masks) (W.tile e28)=true :=
      fits_of h28 _r24_4 h20 h25 h27
    have _r26_0 : allowed 2 (W.atSite e28)=true :=
      project row9 fit26 .zero 2 (by decide)
    have _r26_2 : allowed 1 (W.atSite e20)=true :=
      project row9 fit26 .u 1 (by decide)
    have _r26_3 : allowed 1 (W.atSite e25)=true :=
      project row9 fit26 .v 1 (by decide)
    have _r26_4 : allowed 1 (W.atSite e27)=true :=
      project row9 fit26 .w 1 (by decide)
    have fit27 : fits (⟨1,1,1,3,2⟩:Masks) (W.tile e29)=true :=
      fits_of _r14_0 _r10_3 _r4_3 h26 _r26_0
    have _r27_3 : allowed 1 (W.atSite e26)=true :=
      project row10 fit27 .v 1 (by decide)
    have fit28 : fits (⟨3,8,3,1,3⟩:Masks) (W.tile e31)=true :=
      fits_of h31 _r25_4 h22 _r26_4 h30
    have _r28_0 : allowed 2 (W.atSite e31)=true :=
      project row11 fit28 .zero 2 (by decide)
    have _r28_2 : allowed 1 (W.atSite e22)=true :=
      project row11 fit28 .u 1 (by decide)
    have _r28_4 : allowed 1 (W.atSite e30)=true :=
      project row11 fit28 .w 1 (by decide)
    have fit29 : fits (⟨1,1,1,2,2⟩:Masks) (W.tile e32)=true :=
      fits_of _r15_0 _r10_4 _r4_4 _r26_0 _r28_0
    exact empty_box row12 fit29 (by decide)
  ·
    rcases split_mask _r20_3 1 16 (by decide) with branch30|branch30
    ·
      have fit31 : fits (⟨16,16,8,1,17⟩:Masks) (W.tile e4)=true :=
        fits_of _r10_1 branch22 _r17_1 branch30 _r20_4
      have _r31_4 : allowed 16 (W.atSite e3)=true :=
        project row0 fit31 .w 16 (by decide)
      have fit32 : fits (⟨1,1,1,15,11⟩:Masks) (W.tile e11)=true :=
        fits_of _r10_3 branch30 _r12_1 _r21_3 _r5_1
      have _r32_3 : allowed 7 (W.atSite e9)=true :=
        project row2 fit32 .v 7 (by decide)
      have fit33 : fits (⟨1,16,1,11,11⟩:Masks) (W.tile e13)=true :=
        fits_of _r10_4 _r31_4 _r13_1 _r5_1 _r7_1
      have _r33_3 : allowed 8 (W.atSite e10)=true :=
        project row3 fit33 .v 8 (by decide)
      have _r33_4 : allowed 8 (W.atSite e12)=true :=
        project row3 fit33 .w 8 (by decide)
      have fit34 : fits (⟨3,8,3,3,3⟩:Masks) (W.tile e28)=true :=
        fits_of h28 _r33_3 h20 h25 h27
      have _r34_0 : allowed 2 (W.atSite e28)=true :=
        project row9 fit34 .zero 2 (by decide)
      have _r34_2 : allowed 1 (W.atSite e20)=true :=
        project row9 fit34 .u 1 (by decide)
      have _r34_3 : allowed 1 (W.atSite e25)=true :=
        project row9 fit34 .v 1 (by decide)
      have _r34_4 : allowed 1 (W.atSite e27)=true :=
        project row9 fit34 .w 1 (by decide)
      have fit35 : fits (⟨1,1,1,3,2⟩:Masks) (W.tile e29)=true :=
        fits_of _r14_0 _r10_3 _r4_3 h26 _r34_0
      have _r35_3 : allowed 1 (W.atSite e26)=true :=
        project row10 fit35 .v 1 (by decide)
      have fit36 : fits (⟨3,8,3,1,3⟩:Masks) (W.tile e31)=true :=
        fits_of h31 _r33_4 h22 _r34_4 h30
      have _r36_0 : allowed 2 (W.atSite e31)=true :=
        project row11 fit36 .zero 2 (by decide)
      have _r36_2 : allowed 1 (W.atSite e22)=true :=
        project row11 fit36 .u 1 (by decide)
      have _r36_4 : allowed 1 (W.atSite e30)=true :=
        project row11 fit36 .w 1 (by decide)
      have fit37 : fits (⟨1,1,1,2,2⟩:Masks) (W.tile e32)=true :=
        fits_of _r15_0 _r10_4 _r4_4 _r34_0 _r36_0
      exact empty_box row12 fit37 (by decide)
    ·
      have fit38 : fits (⟨16,16,8,16,17⟩:Masks) (W.tile e4)=true :=
        fits_of _r10_1 branch22 _r17_1 branch30 _r20_4
      have _r38_4 : allowed 1 (W.atSite e3)=true :=
        project row0 fit38 .w 1 (by decide)
      have fit39 : fits (⟨1,16,1,15,11⟩:Masks) (W.tile e11)=true :=
        fits_of _r10_3 branch30 _r12_1 _r21_3 _r5_1
      have _r39_3 : allowed 8 (W.atSite e9)=true :=
        project row2 fit39 .v 8 (by decide)
      have _r39_4 : allowed 8 (W.atSite e10)=true :=
        project row2 fit39 .w 8 (by decide)
      have fit40 : fits (⟨1,1,1,8,11⟩:Masks) (W.tile e13)=true :=
        fits_of _r10_4 _r38_4 _r13_1 _r39_4 _r7_1
      exact empty_box row3 fit40 (by decide)
end Green28R18.Core3
