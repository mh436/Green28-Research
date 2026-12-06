import Candidates
import LocalTable

namespace Green28R18.Core0
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

private def data : Params := ⟨1,3,-1,1,1,-3⟩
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
  ⟨.zero,.one,.zero,.zero,.zero⟩,
  ⟨.zero,.u,.zero,.zero,.v⟩,
  ⟨.zero,.u,.zero,.v,.zero⟩,
  ⟨.zero,.u,.u,.u,.w⟩,
  ⟨.zero,.u,.u,.w,.u⟩,
  ⟨.zero,.u,.v,.zero,.zero⟩,
  ⟨.zero,.u,.w,.u,.u⟩,
  ⟨.zero,.v,.zero,.zero,.u⟩,
  ⟨.zero,.v,.zero,.u,.zero⟩,
  ⟨.zero,.v,.u,.zero,.zero⟩,
  ⟨.zero,.w,.u,.u,.u⟩,
  ⟨.one,.zero,.zero,.zero,.v⟩,
  ⟨.one,.zero,.zero,.v,.zero⟩,
  ⟨.one,.zero,.u,.u,.w⟩,
  ⟨.one,.zero,.u,.w,.u⟩,
  ⟨.one,.zero,.v,.zero,.zero⟩,
  ⟨.one,.zero,.w,.u,.u⟩,
  ⟨.one,.u,.zero,.u,.w⟩,
  ⟨.one,.u,.zero,.w,.u⟩,
  ⟨.one,.u,.u,.zero,.w⟩,
  ⟨.one,.u,.u,.w,.zero⟩,
  ⟨.one,.u,.w,.zero,.u⟩,
  ⟨.one,.u,.w,.u,.zero⟩,
  ⟨.one,.v,.zero,.zero,.zero⟩,
  ⟨.one,.w,.zero,.u,.u⟩,
  ⟨.one,.w,.u,.zero,.u⟩,
  ⟨.one,.w,.u,.u,.zero⟩,
  ⟨.u,.zero,.u,.u,.u⟩,
  ⟨.u,.u,.zero,.u,.u⟩,
  ⟨.u,.u,.u,.zero,.u⟩,
  ⟨.u,.u,.u,.u,.zero⟩,
  ⟨.v,.zero,.zero,.v,.w⟩,
  ⟨.v,.zero,.zero,.w,.v⟩,
  ⟨.v,.zero,.v,.zero,.w⟩,
  ⟨.v,.zero,.v,.w,.zero⟩,
  ⟨.v,.zero,.w,.zero,.v⟩,
  ⟨.v,.zero,.w,.v,.zero⟩,
  ⟨.v,.u,.u,.w,.w⟩,
  ⟨.v,.u,.w,.u,.w⟩,
  ⟨.v,.u,.w,.w,.u⟩,
  ⟨.v,.v,.zero,.zero,.w⟩,
  ⟨.v,.v,.zero,.w,.zero⟩,
  ⟨.v,.v,.w,.zero,.zero⟩,
  ⟨.v,.w,.zero,.zero,.v⟩,
  ⟨.v,.w,.zero,.v,.zero⟩,
  ⟨.v,.w,.u,.u,.w⟩,
  ⟨.v,.w,.u,.w,.u⟩,
  ⟨.v,.w,.v,.zero,.zero⟩,
  ⟨.v,.w,.w,.u,.u⟩,
  ⟨.w,.v,.w,.w,.w⟩,
  ⟨.w,.w,.v,.w,.w⟩,
  ⟨.w,.w,.w,.v,.w⟩,
  ⟨.w,.w,.w,.w,.v⟩]
private theorem table_exact : data.table=recorded := by decide

/-- Each site uses the same actual coefficient at every occurrence. -/
theorem exclude {u w : ℝ} (alpha : Alphabet u w) (R : Realizes ⟨1,3,-1,1,1,-3⟩ u w) (W : FourWord u w) : False := by
  have _hp:=W.positive
  have _ha:=W.left
  have _hb:=W.right
  have _hd:=W.last
  let e0 : Site := ⟨-2,0,0,0⟩
  have h0 : allowed 31 (W.atSite e0)=true := full_mask _
  let e1 : Site := ⟨-1,-1,0,0⟩
  have h1 : allowed 31 (W.atSite e1)=true := full_mask _
  let e2 : Site := ⟨-1,0,-1,0⟩
  have h2 : allowed 31 (W.atSite e2)=true := full_mask _
  let e3 : Site := ⟨-1,0,0,-1⟩
  have h3 : allowed 31 (W.atSite e3)=true := full_mask _
  let e4 : Site := ⟨-1,0,0,0⟩
  have h4 : allowed 31 (W.atSite e4)=true := full_mask _
  let e5 : Site := ⟨0,-2,0,0⟩
  have h5 : allowed 31 (W.atSite e5)=true := full_mask _
  let e6 : Site := ⟨0,-1,-1,0⟩
  have h6 : allowed 31 (W.atSite e6)=true := full_mask _
  let e7 : Site := ⟨0,-1,0,-1⟩
  have h7 : allowed 31 (W.atSite e7)=true := full_mask _
  let e8 : Site := ⟨0,-1,0,0⟩
  have h8 : allowed 31 (W.atSite e8)=true := full_mask _
  let e9 : Site := ⟨0,0,-2,0⟩
  have h9 : allowed 3 (W.atSite e9)=true := by
    have low : W.loc e9<W.t := by dsimp [FourWord.loc,e9];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e10 : Site := ⟨0,0,-1,-1⟩
  have h10 : allowed 3 (W.atSite e10)=true := by
    have low : W.loc e10<W.t := by dsimp [FourWord.loc,e10];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e11 : Site := ⟨0,0,-1,0⟩
  have h11 : allowed 3 (W.atSite e11)=true := by
    have low : W.loc e11<W.t := by dsimp [FourWord.loc,e11];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e12 : Site := ⟨0,0,0,-2⟩
  have h12 : allowed 3 (W.atSite e12)=true := by
    have low : W.loc e12<W.t := by dsimp [FourWord.loc,e12];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e13 : Site := ⟨0,0,0,-1⟩
  have h13 : allowed 3 (W.atSite e13)=true := by
    have low : W.loc e13<W.t := by dsimp [FourWord.loc,e13];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e14 : Site := ⟨0,0,0,0⟩
  have h14 : allowed 8 (W.atSite e14)=true := by
    have place : W.loc e14=W.t := by simp only [FourWord.loc,e14];ring
    rw [FourWord.atSite,place,W.atT]; decide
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
  have fit1 : fits (⟨3,31,31,3,3⟩:Masks) (W.tile e11)=true :=
    fits_of h11 h2 h6 h9 h10
  have _r1_1 : allowed 15 (W.atSite e2)=true :=
    project row2 fit1 .one 15 (by decide)
  have _r1_2 : allowed 15 (W.atSite e6)=true :=
    project row2 fit1 .u 15 (by decide)
  have fit2 : fits (⟨3,31,31,3,3⟩:Masks) (W.tile e13)=true :=
    fits_of h13 h3 h7 h10 h12
  have _r2_1 : allowed 15 (W.atSite e3)=true :=
    project row3 fit2 .one 15 (by decide)
  have _r2_2 : allowed 15 (W.atSite e7)=true :=
    project row3 fit2 .u 15 (by decide)
  have fit3 : fits (⟨8,31,31,3,3⟩:Masks) (W.tile e14)=true :=
    fits_of h14 h4 h8 h11 h13
  have _r3_1 : allowed 24 (W.atSite e4)=true :=
    project row4 fit3 .one 24 (by decide)
  have _r3_2 : allowed 24 (W.atSite e8)=true :=
    project row4 fit3 .u 24 (by decide)
  have _r3_3 : allowed 1 (W.atSite e11)=true :=
    project row4 fit3 .v 1 (by decide)
  have _r3_4 : allowed 1 (W.atSite e13)=true :=
    project row4 fit3 .w 1 (by decide)
  have fit4 : fits (⟨24,31,31,15,15⟩:Masks) (W.tile e4)=true :=
    fits_of _r3_1 h0 h1 _r1_1 _r2_1
  have _r4_0 : allowed 8 (W.atSite e4)=true :=
    project row0 fit4 .zero 8 (by decide)
  have _r4_1 : allowed 25 (W.atSite e0)=true :=
    project row0 fit4 .one 25 (by decide)
  have _r4_2 : allowed 25 (W.atSite e1)=true :=
    project row0 fit4 .u 25 (by decide)
  have _r4_3 : allowed 13 (W.atSite e2)=true :=
    project row0 fit4 .v 13 (by decide)
  have _r4_4 : allowed 13 (W.atSite e3)=true :=
    project row0 fit4 .w 13 (by decide)
  have fit5 : fits (⟨24,25,31,15,15⟩:Masks) (W.tile e8)=true :=
    fits_of _r3_2 _r4_2 h5 _r1_2 _r2_2
  have _r5_0 : allowed 8 (W.atSite e8)=true :=
    project row1 fit5 .zero 8 (by decide)
  have _r5_2 : allowed 25 (W.atSite e5)=true :=
    project row1 fit5 .u 25 (by decide)
  have _r5_3 : allowed 13 (W.atSite e6)=true :=
    project row1 fit5 .v 13 (by decide)
  have _r5_4 : allowed 13 (W.atSite e7)=true :=
    project row1 fit5 .w 13 (by decide)
  have fit6 : fits (⟨8,8,8,1,1⟩:Masks) (W.tile e14)=true :=
    fits_of h14 _r4_0 _r5_0 _r3_3 _r3_4
  exact empty_box row4 fit6 (by decide)
end Green28R18.Core0
