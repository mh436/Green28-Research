import WideDiagonals

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06

namespace Green28R09
variable {A B : Poly} {g p s q t m : ℕ}

private theorem H_bound (c : BandFrame A B g 4 p) (q m : ℕ) :
    (down A (3*g+4)*cut B (·≤q)).coeff m ≤ 1 := by
  rw [← shifted_piece_coeff A B (3*g+4) q m]
  exact (clipped_coefficient_le A B _ _ c.ha c.hb _).trans (bound_of_bit (c.bf _))

/-- All six candidate sites, as well as every other coefficient of H. -/
theorem wide_H_binary (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (hg : 5≤g) (wide : g≤q) : Binary (down A (3*g+4)*cut B (·≤q)) := by
  classical
  let D := down A (3*g+4)
  let E := cut B (·≤q)
  have dBit : Binary D := (upper_suffix_bits c f hg wide).1
  have eBit : Binary E := cut_bin _ _ (fourth_wide_end c f hg wide).2
  have hd : Nonneg D := fun i => (coeff_down _ _ i).symm ▸ c.ha _
  have he : Nonneg E := cut_nn _ _ c.hb
  intro m
  change Bit ((D*E).coeff m)
  by_cases pair : ∃ i j, i+j=m ∧ D.coeff i≠0 ∧ E.coeff j≠0
  · obtain ⟨i,j,eq,di,ej⟩ := pair
    have lower := term_le_coeff D E hd he i j
    rw [(dBit i).resolve_left di,(eBit j).resolve_left ej,one_mul,eq] at lower
    exact Or.inr (le_antisymm (H_bound c q m) lower)
  left
  rw [coeff_mul]
  apply Finset.sum_eq_zero
  rintro ⟨i,j⟩ mem
  by_cases di : D.coeff i=0
  · simp [di]
  have ej : E.coeff j=0 := by
    by_contra ne
    exact pair ⟨i,j,Finset.mem_antidiagonal.mp mem,di,ne⟩
  simp [ej]

theorem H_at_p (c : BandFrame A B g 4 p) (q : ℕ) :
    (down A (3*g+4)*cut B (·≤q)).coeff p=1 := by
  have hd : Nonneg (down A (3*g+4)) := fun i => (coeff_down _ _ i).symm ▸ c.ha _
  have lower := term_le_coeff _ _ hd (cut_nn B (·≤q) c.hb) p 0
  simp only [coeff_down,Nat.add_comm p (3*g+4),c.atM,coeff_cut,if_pos (Nat.zero_le q),c.b0,
    one_mul,Nat.add_zero] at lower
  exact le_antisymm (H_bound c q p) lower

theorem H_after_mix (c : BandFrame A B g 4 p) (f : BandGeometry A B g 4 p s q)
    (hg : 5≤g) (wide : g≤q) (widths : p+q+t=g+4) (pure : t<m) (bound : m≤p+q) :
    (A*B).coeff (3*g+4+m)=(down A (3*g+4)*cut B (·≤q)).coeff m := by
  have sq := f.sq
  have db := c.db
  have eq := retained_coefficient A B (3*g+4≤·) (·≤q) (3*g+4+m) (by
    intro i j sum ai bj
    have al := f.aBand i ai
    have bl := f.bBand j bj
    have jd := le_natDegree_of_ne_zero bj
    omega)
  exact eq.trans (shifted_piece_coeff A B (3*g+4) q m)

/-- The final reviewer's (2,1,1,1) case. If D₀ is a unit then b₁ vanishes. -/
theorem two_one_kills_first (c : BandFrame A B g 4 2)
    (f : BandGeometry A B g 4 2 (g+3) (g+1)) (hg : 5≤g) (d0 : A.coeff (3*g+4)=1) :
    B.coeff 1=0 := by
  have both := fourth_wide_end c f hg (by omega)
  have unit := (both.1 _).resolve_left f.aS
  have db := c.db
  by_contra nz
  have clash := unit_pair_unique A B c.ha c.hb c.bf (g+3) B.natDegree (3*g+4) 1
    unit c.bt (d0 ▸ one_ne_zero) nz (by omega)
  omega

/-- The two scalar interfaces proposed at (2,1,1,1), checked as consequences
    of the real-factor theorem. They are not inputs to that theorem. -/
theorem two_one_equations (c : BandFrame A B g 4 2)
    (f : BandGeometry A B g 4 2 (g+3) (g+1)) (hg : 5≤g) (d0 : A.coeff (3*g+4)=1) :
    (A*B).coeff (g+3)=A.coeff (g+3)+A.coeff 2*B.coeff (g+1) ∧ (A*B).coeff (g+3)=1 ∧
    (A*B).coeff (3*g+4+1)=A.coeff (g+3)+B.coeff 1 ∧ (A*B).coeff (3*g+4+1)=1 := by
  have unit := ((fourth_wide_end c f hg (by omega)).1 _).resolve_left f.aS
  have lo := (c.bf (g+3)).resolve_left (by
    simpa only [Nat.add_zero] using nonzero_sum A B c.ha c.hb f.aS (c.b0 ▸ one_ne_zero))
  have db := c.db
  have idx : g+3+B.natDegree=3*g+4+1 := by omega
  have hi := (c.bf (3*g+4+1)).resolve_left (idx ▸ nonzero_sum A B c.ha c.hb f.aS (c.bt ▸ one_ne_zero))
  have empty : A.coeff 2*B.coeff (g+1)=0 := by
    by_cases ai : A.coeff 2=0
    · simp [ai]
    by_cases bj : B.coeff (g+1)=0
    · simp [bj]
    have clash := unit_pair_unique A B c.ha c.hb c.bf (g+3) 0 2 (g+1) unit c.b0 ai bj (by omega)
    omega
  have z := two_one_kills_first c f hg d0
  exact ⟨by rw [lo,unit,empty,add_zero],lo,by rw [hi,unit,z,add_zero],hi⟩

end Green28R09
