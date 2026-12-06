import WeightRing
import SparseFractions

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R18

def NoRat (u : ℝ) : Prop := ∀ q : ℚ, u ≠ (q : ℝ)

private theorem common_denominator (T : Finset ℝ)
    (rational : ∀ x ∈ T, ∃ q : ℚ, x = (q : ℝ)) :
    ∃ D : ℕ, 0 < D ∧ ∀ x ∈ T, ∃ k : ℤ, x * (D : ℝ) = (k : ℝ) := by
  classical
  induction T using Finset.induction_on with
  | empty => exact ⟨1, by decide, by simp⟩
  | @insert x S hx ih =>
    obtain ⟨q, eq⟩ := rational x (mem_insert_self _ _)
    obtain ⟨D, hD, covers⟩ := ih (fun y hy => rational y (mem_insert_of_mem hy))
    have hd : 0 < q.den := q.den_pos
    have d0 : (q.den : ℝ) ≠ 0 := by exact_mod_cast hd.ne'
    have atx : x * (q.den : ℝ) = q.num := by rw [eq, Rat.cast_def, div_mul_cancel₀ _ d0]
    refine ⟨D * q.den, Nat.mul_pos hD hd, ?_⟩
    intro y hy
    rcases mem_insert.mp hy with rfl | old
    · refine ⟨q.num * (D : ℤ), ?_⟩
      push_cast
      calc
        _ = (y * (q.den : ℝ)) * (D : ℝ) := by ring
        _ = _ := by rw [atx]
    · obtain ⟨k, hk⟩ := covers y old
      refine ⟨k * (q.den : ℤ), ?_⟩
      push_cast
      rw [← mul_assoc, hk]

/-- The unique fractional coefficient in the first factor is irrational. -/
theorem fractional_irrational {A B : Poly} {t} (P : Single A B t) : NoRat (A.coeff t) := by
  intro q eq
  let f : ℚ →+* ℝ := Rat.castHom ℝ
  have qu : A.coeff t ∈ f.range := RingHom.mem_range.mpr ⟨q, eq.symm⟩
  have rat (x) (hx : x ∈ weightValues B) : ∃ r : ℚ, x = (r : ℝ) := by
    obtain ⟨j, _, e⟩ := mem_image.mp hx
    obtain ⟨r, hr⟩ := RingHom.mem_range.mp (P.cofactor_coeff_in_ring f.range qu j)
    exact ⟨r, e.symm.trans hr.symm⟩
  obtain ⟨D, hD, all⟩ := common_denominator _ rat
  have pos : (0:ℝ) < D := by exact_mod_cast hD
  apply P.no_common_step (1/(D:ℝ)) (one_div_pos.mpr pos)
  intro x hx
  obtain ⟨k, hk⟩ := all x hx
  refine ⟨k, ?_⟩
  rw [← div_eq_mul_one_div]
  exact (eq_div_iff pos.ne').mpr hk

theorem affine_unique {u : ℝ} (irr : NoRat u) {a b : ℚ}
    (zero : (a:ℝ) + (b:ℝ)*u = 0) : a=0 ∧ b=0 := by
  have bz : b=0 := by
    by_contra nz
    have rn : (b:ℝ)≠0 := by exact_mod_cast nz
    apply irr (-a/b)
    push_cast
    apply (eq_div_iff rn).2
    linarith only [zero, mul_comm u (b:ℝ)]
  refine ⟨?_, bz⟩
  rw [bz, Rat.cast_zero, zero_mul, add_zero] at zero
  exact_mod_cast zero

end Green28R18
