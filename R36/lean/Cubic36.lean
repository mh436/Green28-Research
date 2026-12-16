import Oriented36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B S : Poly} {h p d : ℕ}

theorem cubicValue (one : S.coeff 0=1) (mon : S.Monic) (three : S.natDegree=3) (x : ℝ) :
    S.eval x=1+S.coeff 1*x+S.coeff 2*x^2+x^3 := by
  have lead := mon.coeff_natDegree
  rw [three] at lead
  rw [eval_eq_sum_range,three,sum_range_succ,sum_range_succ,sum_range_succ,sum_range_succ]
  simp [one,lead]

theorem cubicRange (H : Normalized A B) (sd : S ∣ B) (one : S.coeff 0=1)
    (mon : S.Monic) (three : S.natDegree=3) :
    -3<S.coeff 1 ∧ S.coeff 1<4 ∧ -3<S.coeff 2 ∧ S.coeff 2<4 := by
  have r : S.reverse ∣ A.reverse*B.reverse := by
    obtain ⟨T,e⟩ := sd
    apply dvd_mul_of_dvd_right
    rw [e,reverse_mul_of_domain]
    exact dvd_mul_right _ _
  have rr := reverseNorm H
  have ro : S.reverse.coeff 0=1 := by rw [coeff_zero_reverse,mon.leadingCoeff]
  have rc : S.reverse.Monic := monic_reflect_unit S _ le_rfl one
  have rd := (revDegree S one).trans three
  obtain ⟨v,w⟩ := divTest H.bits (by rw [mul_coeff_zero,H.a0,H.b0,one_mul])
    (dvd_mul_of_dvd_right sd A) one
  have z := (divTest rr.bits (by rw [mul_coeff_zero,rr.a0,rr.b0,one_mul]) r ro).2
  rw [cubicValue one mon three] at v w
  rw [cubicValue ro rc rd,coeff_reverse,coeff_reverse,three,revAt_le (by decide : 1≤3),
    revAt_le (by decide : 2≤3)] at z
  norm_num at v w z
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem Jump.four (H : Normalized A B) (j : Jump S h p)
    (o : Obstruction B S h d) (low : d<h) : 4≤d := by
  have lo := o.lower
  by_contra! bad
  have deg : S.natDegree=3 := by rw [o.degree]; omega
  have e : S.coeff 3=1 := by rw [←deg,o.mon.coeff_natDegree]
  obtain ⟨b1,u1,b2,u2⟩ := cubicRange H o.div o.one o.mon deg
  have ge : (4:ℝ)≤h := by exact_mod_cast (show 4≤h by omega)
  have endbit (i) (hi : 3≤i) : S.coeff i=0 ∨ S.coeff i=1 := by
    rcases hi.eq_or_lt with eq|lt
    · exact Or.inr (eq ▸ e)
    exact Or.inl (coeff_eq_zero_of_natDegree_lt (by omega))
  rcases j with ⟨i,ip,big⟩|⟨r,rp,lt,_,sep⟩
  · have bound : -3<S.coeff i ∧ S.coeff i<4 := by
      by_cases hi : 3≤i
      · rcases endbit i hi with z|z <;> rw [z] <;> norm_num
      rcases (show i=1 ∨ i=2 by omega) with eq|eq
      · rw [eq]; exact ⟨b1,u1⟩
      rw [eq]; exact ⟨b2,u2⟩
    rcases big with l|l <;> linarith [bound.1,bound.2]
  by_cases pp : p=2
  · rw [show p+r=3 by omega,e,pp] at sep
    have := abs_lt.mpr (show -(h:ℝ)<S.coeff 2-1 ∧ S.coeff 2-1<h by constructor <;> linarith)
    exact this.not_le sep
  rw [coeff_eq_zero_of_natDegree_lt (show S.natDegree<p+r by omega),sub_zero] at sep
  rcases endbit p (by omega) with z|z <;> rw [z] at sep <;> norm_num at sep <;> linarith

end Green28R36
