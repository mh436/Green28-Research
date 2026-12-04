import CoefficientRuns
import FourthEqual

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R05 Green28R06

namespace Green28R09
variable {A B : Poly} {g p s q : ℕ}

/-- Beyond L+u only the two upper suffixes contribute. -/
theorem upper_rectangle (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (hg : 5≤g) (wide : g≤q) :
    down (A*B) ((3*g+4)+(g+q))=down A (3*g+4)*down B (g+q) := by
  have da := c.da
  have db := c.db
  have sq := f.sq
  have budget := f.budget
  apply down_rectangle
  intro i j ai bj
  have al := f.aBand i ai
  have bl := f.bBand j bj
  have di := le_natDegree_of_ne_zero ai
  have dj := le_natDegree_of_ne_zero bj
  omega

/-- The suffix constants can vanish. Since p+t ≤ 4 at least one of the
    two complete factors has degree at most two. -/
theorem upper_suffix_bits (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (hg : 5≤g) (wide : g≤q) : Binary (down A (3*g+4)) ∧ Binary (down B (g+q)) := by
  let D := down A (3*g+4)
  let G := down B (g+q)
  have da := c.da
  have db := c.db
  have budget := f.budget
  have md := suffix_degree_monic A c.ma (3*g+4) (by omega)
  have mg := suffix_degree_monic B c.mb (g+q) (by omega)
  have bits : Binary (D*G) := by
    change Binary (down A (3*g+4)*down B (g+q))
    rw [← upper_rectangle c f hg wide]
    exact fun n => (coeff_down _ _ n).symm ▸ c.bf _
  have hd : Nonneg D := fun n => (coeff_down _ _ n).symm ▸ c.ha _
  have hh : Nonneg G := fun n => (coeff_down _ _ n).symm ▸ c.hb _
  have swap : Binary (G*D) := by rwa [mul_comm]
  have bd : Binary D := by
    by_cases small : p≤2
    · exact small_factor_binary_any D G md.2 mg.2 hd hh bits (md.1.trans_le (by omega))
    · have bg := small_factor_binary_any G D mg.2 md.2 hh hd swap (mg.1.trans_le (by omega))
      exact binary_cofactor D G mg.2 bg hd hh bits
  exact ⟨bd,binary_cofactor G D md.2 bd hh hd swap⟩

/-- Reverse-prefix division through the long zero band leaves only the
    indices j ≤ t-p unchecked, with p+q+t=g+4. -/
theorem wide_tail_bits (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (hg : 5≤g) (wide : g≤q) {t : ℕ} (widths : p+q+t=g+4) :
    ∀ j, t<p+j → Bit (B.coeff j) := by
  have bd := (upper_suffix_bits c f hg wide).1
  have sq := f.sq
  have da := c.da
  have db := c.db
  have tail (i : ℕ) (hi : s<i) : Bit (A.coeff i) := by
    by_cases zero : A.coeff i=0
    · exact Or.inl zero
    have loc := f.aBand i zero
    have high : 3*g+4≤i := by omega
    simpa only [coeff_down,Nat.sub_add_cancel high] using bd (i-(3*g+4))
  intro j hj
  exact binary_suffix_cofactor ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩ tail (by omega)

/-- Fourth overlap, an actual wide end. The budget already implies p<g. -/
theorem fourth_wide_end (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (hg : 5≤g) (wide : g≤q) : Binary A ∧ Binary B := by
  let t := g+4-(p+q)
  have widths : p+q+t=g+4 := by have := f.budget; dsimp [t]; omega
  have tail := wide_tail_bits c f hg wide widths
  suffices bb : Binary B from ⟨binary_cofactor A B c.mb bb c.ha c.hb c.bf,bb⟩
  by_cases large : t≤p
  · intro j
    by_cases zero : j=0
    · exact Or.inr (zero ▸ c.b0)
    exact tail j (by omega)
  have small : p≤1 := by omega
  have holes (i : ℕ) (lo : 2≤i) (hi : i≤4) : A.coeff i=0 := by
    by_contra nz
    have loc := Green28R08.first_A_band c i nz
    omega
  have bit1 : Bit (A.coeff 1) := by
    by_contra frac
    have loc := Green28R08.first_A_band c 1 (fun e => frac (Or.inl e))
    exact linear_run_fraction ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩
      (by decide : 0<4) frac holes (tail 4 (by omega))
  have low (i : ℕ) (hi : i≤4) : Bit (A.coeff i) := by
    rcases (show i=0 ∨ i=1 ∨ 2≤i by omega) with rfl | rfl | rest
    · exact Or.inr c.a0
    · exact bit1
    · exact Or.inl (holes i rest hi)
  intro j
  by_cases sm : j≤4
  · exact binary_prefix_cofactor c.ha c.hb c.bf c.a0 low j sm
  exact tail j (by omega)

/-- The actual width depends on the last occupied A index in the first block. -/
def actualWidth (A : Poly) (d : ℕ) : ℕ := d-(cut A (·≤d)).natDegree

theorem geometry_width {h : ℕ} (f : BandGeometry A B g h p s q) (hg : 0<g) :
    actualWidth A (2*g+h)=q := by
  have sq := f.sq
  have budget := f.budget
  have top : (cut A (·≤2*g+h)).natDegree=s := by
    apply natDegree_eq_of_le_of_coeff_ne_zero
    · apply natDegree_le_iff_coeff_eq_zero.mpr
      intro i hi
      by_cases keep : i≤2*g+h
      · rw [coeff_cut,if_pos keep]
        by_contra nz
        have loc := f.aBand i nz
        omega
      · simp [keep]
    · rw [coeff_cut,if_pos (by omega : s≤2*g+h)]
      exact f.aS
  unfold actualWidth
  rw [top]
  omega

/-- Both true end widths are recomputed in their own directions. -/
theorem fourth_wide_either (c : BandFrame A B g 4 p) (cross : BandCrossing A B g 4)
    (hg : 5≤g) (wide : g≤actualWidth A (2*g+4) ∨ g≤actualWidth A.reverse (2*g+4)) :
    Binary A ∧ Binary B := by
  rcases wide with low | high
  · obtain ⟨s,q,f⟩ := c.bands cross
    rw [geometry_width f (by omega)] at low
    exact fourth_wide_end c f hg low
  obtain ⟨s,q,f⟩ := c.reflected.bands (c.reflected_crossing cross)
  rw [geometry_width f (by omega)] at high
  have both := fourth_wide_end c.reflected f hg high
  exact ⟨(bit_reflect A _).1 both.1,(bit_reflect B _).1 both.2⟩

end Green28R09
