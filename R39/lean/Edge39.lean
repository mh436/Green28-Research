import Strip39

noncomputable section
open Polynomial Finset Green28R34 Green28R38
namespace Green28R39

variable {U V W D Q R : ZP} {a : ℝ}

/-- Only the sign test is needed from the local box for k=2, m=0. -/
theorem edge_sign {d r q : ℤ} (pos : 0<a) (lt : a<1) (hi : 2-a<1+a^2)
    (bit : digit q) (box : 0≤(d:ℝ)+(2-a)*q+a^2*r ∧ (d:ℝ)+(2-a)*q+a^2*r≤1) :
    d*r≤0 := by
  have bp := sq_pos_of_pos pos
  have line : 0≤(2-a)*(q:ℝ) ∧ (2-a)*(q:ℝ)<1+a^2 := by
    rcases bit with rfl|rfl <;> push_cast <;> constructor <;> linarith
  by_contra h
  rcases mul_pos_iff.mp (lt_of_not_ge h) with ⟨hd,hr⟩|⟨hd,hr⟩
  · have x : (1:ℝ)≤d := by exact_mod_cast (show 1≤d by omega)
    have y : (1:ℝ)≤r := by exact_mod_cast (show 1≤r by omega)
    linarith [mul_le_mul_of_nonneg_left y bp.le]
  · have x : (d:ℝ)≤-1 := by exact_mod_cast (show d≤-1 by omega)
    have y : (r:ℝ)≤-1 := by exact_mod_cast (show r≤-1 by omega)
    linarith [mul_le_mul_of_nonneg_left y bp.le]

theorem edge_weights {w q r : ℤ} (pos : 0<a) (bit : digit q)
    (lo : 0≤(w:ℝ)-a*q+a^2*r) (orth : (w-2*q)*r=0) :
    0≤w ∧ (r<0 → w=2) := by
  rcases mul_eq_zero.mp orth with d|d
  · have ww := sub_eq_zero.mp d
    rcases bit with qz|qz
    · subst q
      norm_num at ww
      subst w
      norm_num at lo
      exact ⟨le_rfl, fun neg => (not_lt_of_ge lo (mul_neg_of_pos_of_neg
        (sq_pos_of_pos pos) (by exact_mod_cast neg))).elim⟩
    · omega
  · subst r
    have qn : (0:ℝ)≤q := by rcases bit with h|h <;> simp [h]
    have nn : (0:ℝ)≤w := by simp only [Int.cast_zero,mul_zero,add_zero] at lo; linarith [mul_nonneg pos.le qn]
    exact ⟨by exact_mod_cast nn,by omega⟩

/-- At a first negative coefficient of R the delayed product V R is
    still nonnegative. W would have coefficient two there. -/
theorem delayed_nonneg (u : NN U) (v : NN V) (u0 : U.coeff 0=1) (v0 : V.coeff 0=0)
    (spec : ∀ i, 0≤W.coeff i ∧ (R.coeff i<0 → W.coeff i=2))
    (cap : ∀ i, (U*W).coeff i + 2*(V*R).coeff i ≤ 1) : NN R := by
  have w : NN W := fun i => (spec i).1
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    by_contra neg
    have two := (spec i).2 (not_le.mp neg)
    have at_i := u.cell w 0 i
    rw [u0,one_mul,Nat.zero_add,two] at at_i
    have nn : 0≤(V*R).coeff i := by
      rw [coeff_mul]
      apply sum_nonneg
      rintro ⟨x,y⟩ h
      have e : x+y=i := mem_antidiagonal.mp h
      dsimp only
      by_cases hx : x=0
      · rw [hx,v0,zero_mul]
      exact mul_nonneg (v x) (ih y (by omega))
    linarith [cap i]

end Green28R39
