import ProofBase

noncomputable section
open Polynomial Green28

namespace Green28R03

variable {A B : Poly} {h p s q : ℕ}

/-- With no degree deficit the two unit ends of A let us read every coefficient of B. -/
theorem zero_deficit (c : Frame A B h 0) (hh : 2 ≤ h) (g : Bands A B h 0 s q) :
    Binary B := by
  have db := c.db
  have sq := g.sq
  have pos := g.pos
  have bud := g.budget
  have noH : A.coeff h = 0 := by
    by_contra hn
    have ex := unit_pair_unique A B c.ha c.hb c.bf (3*h+1+0) 0 h B.natDegree
      c.atM c.b0 hn (c.bt ▸ one_ne_zero) (by omega)
    omega
  have qh : q ≤ h := by
    by_contra! nq
    have eq : s=h := by omega
    exact g.aS (eq ▸ noH)
  intro j
  by_cases z : B.coeff j=0
  · exact Or.inl z
  rcases g.bBand j z with low|high
  · have eq := coeff_single_pair A B 0 j (by
      intro u v eq au _bv
      have ba := g.aBand u au
      have nh : u ≠ h := fun e => au (e ▸ noH)
      omega)
    simpa only [eq,c.a0,one_mul] using c.bf (0+j)
  · have eq := coeff_single_pair A B (3*h+1+0) j (by
      intro u v eq au bv
      have ba := g.aBand u au
      have da := c.da
      have du := le_natDegree_of_ne_zero au
      have dv := le_natDegree_of_ne_zero bv
      omega)
    simpa only [eq,c.atM,one_mul] using c.bf ((3*h+1+0)+j)

/-- Once a true prefix product has been isolated, a factor of degree at most one
    suffices in place of fairness of that prefix. -/
theorem prefix_binary_from_cut (c : Frame A B h p) (q m : ℕ)
    (eq : cut (A*B) (· ≤ m) = cut A (· ≤ p) * cut B (· ≤ q))
    (input : Fair (cut (A*B) (· ≤ m)) ∨ p≤1 ∨ q≤1) : Binary (cut B (· ≤ q)) := by
  have bc := eq ▸ cut_bin (A*B) (· ≤ m) c.bf
  have mons := monic_prefix_factors A B p q c.ha c.hb c.a0 c.b0 c.ua c.ub bc
  rcases input with fair|small|small
  · exact (fair _ _ mons.1 mons.2 (cut_nn A _ c.ha) (cut_nn B _ c.hb) eq.symm).2
  · exact binary_cofactor _ _ mons.1 (linear_prefix_binary A p small mons.1 c.a0)
      (cut_nn B _ c.hb) (cut_nn A _ c.ha) (by rw [mul_comm]; exact bc)
  · exact linear_prefix_binary B q small mons.2 c.b0

/-- The exceptional prefix with p=1 and q=h is read from the high unit of A. -/
theorem thin_corner (c : Frame A B h 1) (hh : 2 ≤ h) (g : Bands A B h 1 s h) :
    Binary B := by
  have db := c.db
  have sq := g.sq
  have da := c.da
  have eq := coeff_single_pair A B (3*h+1) B.natDegree (by
    intro u v eq au bv
    have bb := g.bBand v bv
    have du := le_natDegree_of_ne_zero au
    have dv := le_natDegree_of_ne_zero bv
    omega)
  have bit : Bit (A.coeff (3*h+1)) := by
    simpa only [eq,c.bt,mul_one] using c.bf ((3*h+1)+B.natDegree)
  have az : A.coeff (3*h+1)=0 := by
    rcases bit with z|unit
    · exact z
    · have ex := unit_pair_unique A B c.ha c.hb c.bf (3*h+1) 0 s B.natDegree
        unit c.b0 g.aS (c.bt ▸ one_ne_zero) (by omega)
      omega
  intro j
  have eq' := coeff_single_pair A B (3*h+1+1) j (by
    intro u v eq au bv
    have ba := g.aBand u au
    have du := le_natDegree_of_ne_zero au
    have dv := le_natDegree_of_ne_zero bv
    have nh : u ≠ 3*h+1 := fun e => au (e ▸ az)
    omega)
  simpa only [eq',c.atM,one_mul] using c.bf ((3*h+1+1)+j)

/-- For positive degree deficit, all low-band coefficients of the shorter factor
    are binary using just the original prefix and the binary product. -/
theorem low_band (c : Frame A B h p) (hh : 2 ≤ h) (hp : 0<p)
    (g : Bands A B h p s q) (lo : Fair (cut (A*B) (· ≤ h+1))) :
    ∀ j, j ≤ q → Bit (B.coeff j) := by
  have budget := g.budget
  have db := c.db
  by_cases qz : q=0
  · intro j jq
    exact Or.inr ((show j=0 by omega) ▸ c.b0)
  by_cases thin : p=1 ∧ q=h
  · obtain ⟨rfl,rfl⟩ := thin
    exact fun j _ => thin_corner c hh g j
  have pure (m : ℕ) (am : m<h+p) (bm : m<h+q)
      (fit : ∀ i j, A.coeff i ≠ 0 → B.coeff j ≠ 0 → i≤p → j≤q → i+j≤m)
      (below : m<3*h+1) : cut (A*B) (· ≤ m)=cut A (· ≤ p)*cut B (· ≤ q) := by
    apply cut_mul
    intro i j ai bj
    constructor
    · intro eq
      have ra := g.aBand i ai
      have rb := g.bBand j bj
      omega
    · rintro ⟨ip,jq⟩
      exact fit i j ai bj ip jq
  have lower : Binary (cut B (· ≤ q)) := by
    by_cases wide : 2≤p ∧ 2≤q
    · have eq := pure (h+1) (by omega) (by omega) (by intros; omega) (by omega)
      exact prefix_binary_from_cut c q (h+1) eq (Or.inl lo)
    · by_cases corner : p=h ∧ q=1
      · have eq := pure h (by omega) (by omega) (by
          intro i j ai bj ip jq
          by_contra! bad
          have ex := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree i j c.a0 c.bt
            ai bj (by omega)
          omega) (by omega)
        exact prefix_binary_from_cut c q h eq (Or.inr (Or.inr (by omega)))
      · have fit : p+q≤h := by omega
        have eq := pure (p+q) (by omega) (by omega) (by intros; omega) (by omega)
        exact prefix_binary_from_cut c q (p+q) eq (Or.inr (by omega))
  intro j jq
  simpa only [coeff_cut,if_pos jq] using lower j

/-- Every index below h is in the low band or has zero coefficient. -/
theorem low_indices (c : Frame A B h p) (hh : 2 ≤ h) (hp : 0<p)
    (cross : Crossing A B h) (lo : Fair (cut (A*B) (· ≤ h+1))) :
    ∀ j, j<h → Bit (B.coeff j) := by
  obtain ⟨s,q,g⟩ := c.bands cross
  intro j hj
  by_cases z : B.coeff j=0
  · exact Or.inl z
  · have band := g.bBand j z
    exact low_band c hh hp g lo j (by omega)

/-- With p=1 the only position missed by the two strict end strips is j=h. -/
theorem middle_index (c : Frame A B h 1) (hh : 2 ≤ h)
    (cross : Crossing A B h) (lo : Fair (cut (A*B) (· ≤ h+1))) :
    Bit (B.coeff h) := by
  obtain ⟨s,q,g⟩ := c.bands cross
  by_cases z : B.coeff h=0
  · exact Or.inl z
  rcases g.bBand h z with low|high
  · exact low_band c hh (by omega) g lo h low
  · have eq := coeff_single_pair A B 0 h (by
      intro u v eq au bv
      have ba := g.aBand u au
      have bb := g.bBand v bv
      omega)
    simpa only [eq,c.a0,one_mul] using c.bf (0+h)

end Green28R03
