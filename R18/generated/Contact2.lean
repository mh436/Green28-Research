import Candidates
import LocalTable

namespace Green28R18.Core2
set_option maxRecDepth 16000
set_option maxHeartbeats 4000000

private def data : Params := ⟨1,1,-1,1,-3,5⟩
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
  ⟨.v,.zero,.zero,.v,.v⟩,
  ⟨.v,.zero,.v,.zero,.v⟩,
  ⟨.v,.zero,.v,.v,.zero⟩,
  ⟨.v,.v,.zero,.zero,.v⟩,
  ⟨.v,.v,.zero,.v,.zero⟩,
  ⟨.v,.v,.v,.zero,.zero⟩,
  ⟨.w,.v,.v,.w,.w⟩,
  ⟨.w,.v,.w,.v,.w⟩,
  ⟨.w,.v,.w,.w,.v⟩,
  ⟨.w,.w,.v,.v,.w⟩,
  ⟨.w,.w,.v,.w,.v⟩,
  ⟨.w,.w,.w,.v,.v⟩]
private theorem table_exact : data.table=recorded := by decide

/-- Each site uses the same actual coefficient at every occurrence. -/
theorem exclude {u w : ℝ} (alpha : Alphabet u w) (R : Realizes ⟨1,1,-1,1,-3,5⟩ u w) (W : FourWord u w) : False := by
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
  have row0 : W.tile e4∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e4
  have row1 : W.tile e8∈recorded := by
    rw [←table_exact];exact site_row W (p:=data) R alpha.irr e8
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
  exact empty_box row1 fit2 (by decide)
end Green28R18.Core2
