import LeafCases
import ThirdEnds

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06

namespace Green28ReviewR07

private theorem mirror_pair {A B : Poly} (c : Normalized A B) :
    Normalized A.reverse B.reverse := by
  refine ⟨monic_reflect_unit _ _ le_rfl c.a0, monic_reflect_unit _ _ le_rfl c.b0,
    fun i => (coeff_reverse A i).symm ▸ c.ha _, fun i => (coeff_reverse B i).symm ▸ c.hb _,
    ?_, ?_, ?_⟩
  · rw [← reverse_mul_of_domain]
    exact (bit_reflect _ _).2 c.bits
  · simpa only [coeff_zero_reverse] using c.ma.leadingCoeff
  · simpa only [coeff_zero_reverse] using c.mb.leadingCoeff

private theorem first_pair {A B : Poly} (c : Normalized A B) (size : 2 ≤ B.natDegree)
    (upper : B.coeff (B.natDegree-2) ≠ 0) (lower : ¬ Bit (B.coeff 2)) :
    A.coeff 1 ≠ 0 ∧ B.coeff 1 ≠ 0 := by
  have kill : A.coeff 2 = 0 := by
    by_contra nz
    have e := unit_pair_unique A B c.ha c.hb c.bits 0 B.natDegree 2 (B.natDegree-2)
      c.a0 c.mb.coeff_natDegree nz upper (by omega)
    omega
  have sum2 : (A*B).coeff 2 = B.coeff 2 + A.coeff 1 * B.coeff 1 := by
    rw [diagonal_coeff]
    norm_num [Finset.sum_range_succ, c.a0, kill, add_comm]
  have nz : A.coeff 1 * B.coeff 1 ≠ 0 := by
    intro zero
    apply lower
    simpa only [sum2, zero, add_zero] using c.bits 2
  exact ⟨fun h => nz (by rw [h,zero_mul]), fun h => nz (by rw [h,mul_zero])⟩

/-- In any normalized binary product the entries two places from the two
    ends of a factor include a binary coefficient. -/
theorem second_end_bit {A B : Poly} (c : Normalized A B) (size : 2 ≤ B.natDegree) :
    Bit (B.coeff 2) ∨ Bit (B.coeff (B.natDegree-2)) := by
  by_cases lo : Bit (B.coeff 2)
  · exact Or.inl lo
  right
  by_contra hi
  have nz : B.coeff 2 ≠ 0 := fun eq => lo (Or.inl eq)
  have nz' : B.coeff (B.natDegree-2) ≠ 0 := fun eq => hi (Or.inl eq)
  have first := (first_pair c size nz' lo).1
  have near_top : B.coeff (B.natDegree-1) = 0 := by
    by_contra occupied
    have e := unit_pair_unique A B c.ha c.hb c.bits 0 B.natDegree 1 (B.natDegree-1)
      c.a0 c.mb.coeff_natDegree first occupied (by omega)
    omega
  have degree : B.reverse.natDegree = B.natDegree := degree_reflect_unit B _ le_rfl c.b0
  have l : B.reverse.coeff 2 = B.coeff (B.natDegree-2) := by
    rw [coeff_reverse, revAt_le size]
  have u : B.reverse.coeff (B.reverse.natDegree-2) = B.coeff 2 := by
    rw [degree,coeff_reverse,revAt_le (by omega),show B.natDegree-(B.natDegree-2)=2 by omega]
  have high_first := (first_pair (mirror_pair c) (by omega) (by rwa [u]) (by rwa [l])).2
  apply high_first
  rwa [coeff_reverse, revAt_le (by omega : 1≤B.natDegree)]


private theorem quadratic_prefix {A B : Poly} {g : ℕ}
    (c : BandFrame A B g 4 g) (hg : 3 ≤ g)
    (band : ∀ j, B.coeff j ≠ 0 → j ≤ 2 ∨ g+2 ≤ j)
    (edge : Bit (B.coeff (g+2))) : Binary (cut B (· ≤ 2)) := by
  have degree := c.db
  have gap (i : ℕ) (ai : A.coeff i ≠ 0) : i ≤ g ∨ 2*g ≤ i := by
    have h := c.incl i B.natDegree ai (c.bt ▸ one_ne_zero)
    omega
  have recover (m : ℕ) (eq : cut (A*B) (· ≤ m) = cut A (· ≤ g) * cut B (· ≤ 2)) :
      Binary (cut B (· ≤ 2)) := by
    have bits := eq ▸ cut_bin (A*B) (· ≤ m) c.bf
    obtain ⟨ma,mb⟩ := monic_prefix_factors A B g 2 c.ha c.hb c.a0 c.b0 c.ua c.ub bits
    apply small_factor_binary_any (cut B (· ≤ 2)) (cut A (· ≤ g)) mb ma
      (cut_nn _ _ c.hb) (cut_nn _ _ c.ha) _ (prefix_deg B 2)
    rwa [mul_comm]
  rcases edge with zero | unit
  · apply recover (g+2)
    apply cut_mul
    intro i j ai bj
    have a := gap i ai
    have b := band j bj
    have ne : j ≠ g+2 := fun e => bj (e ▸ zero)
    omega
  · apply recover (g+1)
    apply cut_mul
    intro i j ai bj
    have a := gap i ai
    have b := band j bj
    constructor
    · omega
    · rintro ⟨ig,jr⟩
      by_contra! ex
      have clash := unit_pair_unique A B c.ha c.hb c.bf 0 (g+2) i j c.a0 unit ai bj (by omega)
      omega

/-- Fourth-layer equal-deficit case with two positions of width at each end.
    The hypotheses specify a normalized product, its gap and the end supports. -/
theorem fourth_balanced_ends {A B : Poly} {g : ℕ}
    (c : BandFrame A B g 4 g) (hg : 3 ≤ g)
    (band : ∀ j, B.coeff j ≠ 0 → j ≤ 2 ∨ g+2 ≤ j) : Binary A ∧ Binary B := by
  have degree : B.natDegree = g+4 := by have := c.db; omega
  have opposite : ∀ j, B.reverse.coeff j ≠ 0 → j ≤ 2 ∨ g+2 ≤ j := by
    intro j nz
    have bound := (le_natDegree_of_ne_zero nz).trans B.reverse_natDegree_le
    rw [coeff_reverse,revAt_le bound] at nz
    have h := band _ nz
    omega
  have high_entry : B.reverse.coeff (g+2) = B.coeff 2 := by
    rw [coeff_reverse,revAt_le (by omega),show B.natDegree-(g+2)=2 by omega]
  have low_entry : B.reverse.coeff 2 = B.coeff (g+2) := by
    rw [coeff_reverse,revAt_le (by omega),show B.natDegree-2=g+2 by omega]
  have lower := quadratic_prefix c hg band
  have upper (lo : Bit (B.coeff 2)) : Binary (cut B.reverse (· ≤ 2)) :=
    quadratic_prefix c.reflected hg opposite (by rwa [high_entry])
  have ctx : Normalized A B := ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩
  have both : Bit (B.coeff 2) ∧ Bit (B.coeff (g+2)) := by
    rcases second_end_bit ctx (by omega) with lo | hi
    · refine ⟨lo,?_⟩
      simpa only [coeff_cut,if_pos (Nat.le_refl 2),low_entry] using upper lo 2
    · rw [show B.natDegree-2=g+2 by omega] at hi
      refine ⟨?_,hi⟩
      simpa only [coeff_cut,if_pos (Nat.le_refl 2)] using lower hi 2
  have low := lower both.2
  have high := upper both.1
  have bits : Binary B := by
    intro j
    by_cases zero : B.coeff j=0
    · exact Or.inl zero
    rcases band _ zero with lo | hi
    · simpa only [coeff_cut,if_pos lo] using low j
    · have bound := le_natDegree_of_ne_zero zero
      have short : B.natDegree-j ≤ 2 := by omega
      have back := Green28R05.reflected_entry B bound
      simpa only [coeff_cut,if_pos short,back] using high (B.natDegree-j)
  exact ⟨binary_cofactor A B c.mb bits c.ha c.hb c.bf,bits⟩

#check second_end_bit
#check fourth_balanced_ends
#print axioms second_end_bit
#print axioms fourth_balanced_ends
end Green28ReviewR07
