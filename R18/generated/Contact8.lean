import Candidates
import LocalTable

namespace Green28R18.Core8
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

private def data : Params := ⟨1,1,-1,1,2,-3⟩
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
  ⟨.zero,.u,.v,.zero,.zero⟩,
  ⟨.zero,.v,.zero,.zero,.u⟩,
  ⟨.zero,.v,.zero,.u,.zero⟩,
  ⟨.zero,.v,.u,.zero,.zero⟩,
  ⟨.one,.zero,.zero,.zero,.v⟩,
  ⟨.one,.zero,.zero,.v,.zero⟩,
  ⟨.one,.zero,.v,.zero,.zero⟩,
  ⟨.one,.v,.zero,.zero,.zero⟩,
  ⟨.u,.zero,.zero,.zero,.u⟩,
  ⟨.u,.zero,.zero,.u,.zero⟩,
  ⟨.u,.zero,.u,.zero,.zero⟩,
  ⟨.u,.u,.zero,.zero,.zero⟩,
  ⟨.v,.zero,.zero,.u,.w⟩,
  ⟨.v,.zero,.zero,.v,.v⟩,
  ⟨.v,.zero,.zero,.w,.u⟩,
  ⟨.v,.zero,.u,.zero,.w⟩,
  ⟨.v,.zero,.u,.w,.zero⟩,
  ⟨.v,.zero,.v,.zero,.v⟩,
  ⟨.v,.zero,.v,.v,.zero⟩,
  ⟨.v,.zero,.w,.zero,.u⟩,
  ⟨.v,.zero,.w,.u,.zero⟩,
  ⟨.v,.u,.zero,.zero,.w⟩,
  ⟨.v,.u,.zero,.w,.zero⟩,
  ⟨.v,.u,.w,.zero,.zero⟩,
  ⟨.v,.v,.zero,.zero,.v⟩,
  ⟨.v,.v,.zero,.v,.zero⟩,
  ⟨.v,.v,.v,.zero,.zero⟩,
  ⟨.v,.w,.zero,.zero,.u⟩,
  ⟨.v,.w,.zero,.u,.zero⟩,
  ⟨.v,.w,.u,.zero,.zero⟩,
  ⟨.w,.zero,.u,.w,.w⟩,
  ⟨.w,.zero,.v,.v,.w⟩,
  ⟨.w,.zero,.v,.w,.v⟩,
  ⟨.w,.zero,.w,.u,.w⟩,
  ⟨.w,.zero,.w,.v,.v⟩,
  ⟨.w,.zero,.w,.w,.u⟩,
  ⟨.w,.u,.zero,.w,.w⟩,
  ⟨.w,.u,.w,.zero,.w⟩,
  ⟨.w,.u,.w,.w,.zero⟩,
  ⟨.w,.v,.zero,.v,.w⟩,
  ⟨.w,.v,.zero,.w,.v⟩,
  ⟨.w,.v,.v,.zero,.w⟩,
  ⟨.w,.v,.v,.w,.zero⟩,
  ⟨.w,.v,.w,.zero,.v⟩,
  ⟨.w,.v,.w,.v,.zero⟩,
  ⟨.w,.w,.zero,.u,.w⟩,
  ⟨.w,.w,.zero,.v,.v⟩,
  ⟨.w,.w,.zero,.w,.u⟩,
  ⟨.w,.w,.u,.zero,.w⟩,
  ⟨.w,.w,.u,.w,.zero⟩,
  ⟨.w,.w,.v,.zero,.v⟩,
  ⟨.w,.w,.v,.v,.zero⟩,
  ⟨.w,.w,.w,.zero,.u⟩,
  ⟨.w,.w,.w,.u,.zero⟩]
private theorem table_exact : data.table=recorded := by decide

/-- Each site uses the same actual coefficient at every occurrence. -/
theorem exclude {u w : ℝ} (alpha : Alphabet u w) (R : Realizes ⟨1,1,-1,1,2,-3⟩ u w) (W : FourWord u w) : False := by
  have _hp:=W.positive
  have _ha:=W.left
  have _hb:=W.right
  have _hd:=W.last
  let e0 : Site := ⟨-2,1,0,0⟩
  have h0 : allowed 31 (W.atSite e0)=true := full_mask _
  let e1 : Site := ⟨-1,0,0,0⟩
  have h1 : allowed 31 (W.atSite e1)=true := full_mask _
  let e2 : Site := ⟨-1,1,-1,0⟩
  have h2 : allowed 31 (W.atSite e2)=true := full_mask _
  let e3 : Site := ⟨-1,1,0,-1⟩
  have h3 : allowed 31 (W.atSite e3)=true := full_mask _
  let e4 : Site := ⟨-1,1,0,0⟩
  have h4 : allowed 4 (W.atSite e4)=true := by
    have place : W.loc e4=W.a+W.t := by simp only [FourWord.loc,e4];ring
    rw [FourWord.atSite,place,W.atContact]; decide
  let e5 : Site := ⟨0,-1,0,0⟩
  have h5 : allowed 31 (W.atSite e5)=true := full_mask _
  let e6 : Site := ⟨0,0,-1,0⟩
  have h6 : allowed 3 (W.atSite e6)=true := by
    have low : W.loc e6<W.t := by dsimp [FourWord.loc,e6];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e7 : Site := ⟨0,0,0,-1⟩
  have h7 : allowed 3 (W.atSite e7)=true := by
    have low : W.loc e7<W.t := by dsimp [FourWord.loc,e7];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e8 : Site := ⟨0,0,0,0⟩
  have h8 : allowed 8 (W.atSite e8)=true := by
    have place : W.loc e8=W.t := by simp only [FourWord.loc,e8];ring
    rw [FourWord.atSite,place,W.atT]; decide
  let e9 : Site := ⟨1,-2,0,0⟩
  have h9 : allowed 31 (W.atSite e9)=true := full_mask _
  let e10 : Site := ⟨1,-1,-1,0⟩
  have h10 : allowed 3 (W.atSite e10)=true := by
    have low : W.loc e10<W.t := by dsimp [FourWord.loc,e10];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e11 : Site := ⟨1,-1,0,-1⟩
  have h11 : allowed 3 (W.atSite e11)=true := by
    have low : W.loc e11<W.t := by dsimp [FourWord.loc,e11];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  let e12 : Site := ⟨1,-1,0,0⟩
  have h12 : allowed 3 (W.atSite e12)=true := by
    have low : W.loc e12<W.t := by dsimp [FourWord.loc,e12];omega
    unfold FourWord.atSite
    rcases W.before _ low with v|v <;> (rw [v]; decide)
  have row0 : W.tile e4∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e4
  have row1 : W.tile e8∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e8
  have row2 : W.tile e12∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e12
  have fit1 : fits (⟨4,31,31,31,31⟩:Masks) (W.tile e4)=true :=
    fits_of h4 h0 h1 h2 h3
  have _r1_1 : allowed 5 (W.atSite e0)=true :=
    project row0 fit1 .one 5 (by decide)
  have _r1_2 : allowed 5 (W.atSite e1)=true :=
    project row0 fit1 .u 5 (by decide)
  have _r1_3 : allowed 5 (W.atSite e2)=true :=
    project row0 fit1 .v 5 (by decide)
  have _r1_4 : allowed 5 (W.atSite e3)=true :=
    project row0 fit1 .w 5 (by decide)
  have fit2 : fits (⟨8,5,31,3,3⟩:Masks) (W.tile e8)=true :=
    fits_of h8 _r1_2 h5 h6 h7
  have _r2_1 : allowed 4 (W.atSite e1)=true :=
    project row1 fit2 .one 4 (by decide)
  have _r2_2 : allowed 16 (W.atSite e5)=true :=
    project row1 fit2 .u 16 (by decide)
  have _r2_3 : allowed 1 (W.atSite e6)=true :=
    project row1 fit2 .v 1 (by decide)
  have _r2_4 : allowed 1 (W.atSite e7)=true :=
    project row1 fit2 .w 1 (by decide)
  have fit3 : fits (⟨3,16,31,3,3⟩:Masks) (W.tile e12)=true :=
    fits_of h12 _r2_2 h9 h10 h11
  exact empty_box row2 fit3 (by decide)
end Green28R18.Core8
