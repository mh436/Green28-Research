import FourthEqual

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R05 Green28R06

namespace Green28R08
variable {A B : Poly} {g q : ℕ}

/-- The two interfaces are g+2 and b=g+3. The latter is always saturated. -/
theorem successor_two_prefix (c : BandFrame A B g 4 (g+1)) (hg : 5≤g)
    (band : ∀ j, B.coeff j≠0 → j≤2 ∨ g+2≤j) (edge : Bit (B.coeff (g+2))) :
    Binary (cut B (·≤2)) := by
  have deg : B.natDegree=g+3 := by have := c.db; omega
  have noTop (i j : ℕ) (ai : A.coeff i≠0) (bj : B.coeff j≠0) (lo : j≤2) : i+j≠g+3 := by
    intro eq
    have clash := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree i j c.a0 c.bt ai bj (by omega)
    omega
  rcases edge with zero | unit
  · apply rectangle_prefix c (·≤g+2) (by decide : 2≤4) (r:=g+1)
    apply cut_mul
    intro i j ai bj
    have a := first_A_band c i ai
    have b := band j bj
    have ne : j≠g+2 := fun e => bj (e ▸ zero)
    constructor
    · omega
    · rintro ⟨il,jl⟩
      have diff := noTop i j ai bj jl
      omega
  · apply rectangle_prefix c (·<g+2) (by decide : 2≤4) (r:=g+1)
    apply cut_mul
    intro i j ai bj
    have b := band j bj
    constructor
    · omega
    · rintro ⟨il,jl⟩
      have diff := noTop i j ai bj jl
      by_contra! ex
      have clash := unit_pair_unique A B c.ha c.hb c.bf 0 (g+2) i j c.a0 unit ai bj (by omega)
      omega

/-- When only the leading term occupies the upper B band, degree b+2 reads a₂
    unchanged. A fractional a₁ then forces b₂ to be occupied, killing a_p. -/
theorem successor_top_hole (c : BandFrame A B g 4 (g+1)) (hg : 5≤g)
    (band : ∀ j, B.coeff j≠0 → j≤3 ∨ g+3≤j) (frac : ¬ Bit (A.coeff 1)) :
    A.coeff (g+1)=0 := by
  have deg : B.natDegree=g+3 := by have := c.db; omega
  have a2bit : Bit (A.coeff 2) := by
    have eq := coeff_single_pair A B 2 B.natDegree (by
      intro i j ij ai bj
      have a := first_A_band c i ai
      have b := band j bj
      have jb := le_natDegree_of_ne_zero bj
      omega)
    simpa only [eq,c.bt,mul_one] using c.bf (2+B.natDegree)
  have a1nz : A.coeff 1 ≠ 0 := fun eq => frac (Or.inl eq)
  have b1nz : B.coeff 1 ≠ 0 := by
    intro z
    have single := coeff_single_pair A B 1 0 (by
      intro i j ij _ bj
      have diff : j≠1 := fun e => bj (e ▸ z)
      omega)
    apply frac
    simpa only [single,c.b0,mul_one] using c.bf (1+0)
  have positive := mul_pos (lt_of_le_of_ne (c.ha 1) a1nz.symm) (lt_of_le_of_ne (c.hb 1) b1nz.symm)
  have strict : A.coeff 1 * B.coeff 1 < 1 := calc
    _ ≤ A.coeff 1 * 1 := mul_le_mul_of_nonneg_left (c.ub 1) (c.ha 1)
    _ < 1 := by simpa using lt_of_le_of_ne (c.ua 1) (fun e => frac (Or.inr e))
  have b2 : B.coeff 2 ≠ 0 := by
    intro zero
    have eq : (A*B).coeff 2=A.coeff 1*B.coeff 1+A.coeff 2 := by
      rw [diagonal_coeff]
      norm_num [Finset.sum_range_succ,c.a0,c.b0,zero,add_comm]
    rcases c.bf 2 with b | b <;> rw [eq] at b <;> rcases a2bit with a | a <;> linarith
  by_contra nz
  have clash := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree (g+1) 2 c.a0 c.bt nz b2 (by omega)
  omega

/-- An exact mask for a cubic prefix. It always omits b and retains b+1
    precisely when the exterior term there, a₁ b_b, is zero. -/
theorem successor_cubic_mask (c : BandFrame A B g 4 (g+1)) (hg : 5≤g)
    (band : ∀ j, B.coeff j≠0 → j≤3 ∨ g+3≤j) :
    cut (A*B) (fun n => n<g+3 ∨ (n=g+4 ∧ A.coeff 1=0)) =
      cut A (·≤g+1)*cut B (·≤3) := by
  have deg : B.natDegree=g+3 := by have := c.db; omega
  apply cut_mul
  intro i j ai bj
  have a := first_A_band c i ai
  have b := band j bj
  have jb := le_natDegree_of_ne_zero bj
  constructor
  · rintro (below | ⟨next,absent⟩)
    · omega
    · have diff : i≠1 := fun e => ai (e ▸ absent)
      omega
  · rintro ⟨il,jl⟩
    by_cases below : i+j<g+3
    · exact Or.inl below
    have different : i+j≠g+3 := by
      intro eq
      have clash := unit_pair_unique A B c.ha c.hb c.bf 0 B.natDegree i j c.a0 c.bt ai bj (by omega)
      omega
    right
    refine ⟨by omega, ?_⟩
    by_cases bit : Bit (A.coeff 1)
    · rcases bit with zero | unit
      · exact zero
      have clash := unit_pair_unique A B c.ha c.hb c.bf 1 B.natDegree i j unit c.bt ai bj (by omega)
      omega
    have hole := successor_top_hole c hg band bit
    exact (ai ((show i=g+1 by omega) ▸ hole)).elim

private theorem successor_small_side (c : BandFrame A B g 4 (g+1)) (hg : 5≤g) (small : q≤1)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ g+q≤j) : Binary B := by
  let z := 3-q
  have deg : B.natDegree=g+q+z := by have := c.db; dsimp [z]; omega
  have low := linear_prefix_bits c deg (by dsimp [z]; omega) small band
  have opp := reverse_cover deg band
  apply join_binary_ends deg band low
  rcases (show q=0 ∨ q=1 by omega) with rfl | rfl
  · exact rectangle_prefix c.reflected _ (by decide : 3≤4) (successor_cubic_mask c.reflected hg opp)
  · have edge : Bit (B.reverse.coeff (g+2)) := by
      rw [coeff_reverse,revAt_le (by omega),show B.natDegree-(g+2)=1 by omega]
      exact low 1 le_rfl
    exact successor_two_prefix c.reflected hg opp edge

/-- Two consecutive interface degrees, all four width allocations, both orientations. -/
theorem fourth_successor (c : BandFrame A B g 4 (g+1)) (hg : 5≤g) (small : q≤3)
    (band : ∀ j, B.coeff j≠0 → j≤q ∨ g+q≤j) : Binary B := by
  by_cases narrow : q≤1
  · exact successor_small_side c hg narrow band
  have deg : B.natDegree=g+q+(3-q) := by have := c.db; omega
  exact (bit_reflect B _).1 (successor_small_side c.reflected hg (by omega : 3-q≤1)
    (reverse_cover deg band))

end Green28R08
