import Correlation39

noncomputable section
open Polynomial Finset Green28R34 Green28R38
namespace Green28R39

def excess (f : ZP) := ∑ i∈f.support, f.coeff i*(f.coeff i-1)

theorem excess_at (f : ZP) {m : ℕ} (hm : f.natDegree≤m) :
    (f*reflect m f).coeff m - f.eval 1=excess f := by
  rw [dot_at,int_mass f hm,← sum_sub_distrib,excess]
  have ss : f.support ⊆ range (m+1) := by
    intro i hi
    exact mem_range_succ_iff.mpr ((le_natDegree_of_ne_zero (mem_support_iff.mp hi)).trans hm)
  rw [sum_subset ss (by
    intro i _ hi
    simp only [mem_support_iff,not_not] at hi
    exact by rw [hi,zero_mul])]
  apply sum_congr rfl
  intro i _
  ring

theorem excess_nonneg (f : ZP) : 0≤excess f := by
  rw [← excess_at f le_rfl]
  exact sub_nonneg.mpr (int_energy f le_rfl)

/-- The two integer factors on the right may be signed and completely arbitrary. -/
theorem defect_gram {D R P Q : ZP} (eq : D*R=P*Q) :
    0 ≤ excess P + excess Q + 2*(∑ i∈D.support,D.coeff i * R.coeff i) := by
  by_cases ne : D=0
  · simp only [ne,support_zero,sum_empty,mul_zero,add_zero]
    exact add_nonneg (excess_nonneg P) (excess_nonneg Q)
  obtain ⟨f,g,h,t,hd,hp,hq,hr⟩ := split_int ne eq
  let m := f.natDegree+g.natDegree+h.natDegree+t.natDegree
  have hf : f.natDegree≤m := by dsimp [m];omega
  have hg : g.natDegree≤m := by dsimp [m];omega
  have hh : h.natDegree≤m := by dsimp [m];omega
  have ht : t.natDegree≤m := by dsimp [m];omega
  obtain ⟨Z,bz,mz,zz⟩ := patch f g h t hf hg hh ht
  rw [←hp,←hq,←hd,←hr] at zz
  rw [←hp,←hq] at mz
  have pd : P.natDegree≤m+m := by rw [hp];exact natDegree_mul_le.trans (add_le_add hf hh)
  have qd : Q.natDegree≤m+m := by rw [hq];exact natDegree_mul_le.trans (add_le_add hg ht)
  have dd : D.natDegree≤m+m := by rw [hd];exact natDegree_mul_le.trans (add_le_add hf hg)
  have e := int_energy Z bz
  rw [mz,zz,coeff_add,coeff_add,coeff_add,
      dot_at D R,dot_at R D] at e
  have ep := excess_at P pd
  have eqn := excess_at Q qd
  have comm : ∀ i : ℕ, R.coeff i*D.coeff i=D.coeff i*R.coeff i := fun _ => mul_comm _ _
  simp_rw [comm] at e
  have ss : D.support ⊆ range (m+m+1) := by
    intro i hi
    exact mem_range_succ_iff.mpr ((le_natDegree_of_ne_zero (mem_support_iff.mp hi)).trans dd)
  rw [sum_subset ss (by
    intro i _ hi
    simp only [mem_support_iff,not_not] at hi
    exact by rw [hi,zero_mul])]
  omega

theorem defect_square {D R Q : ZP} (eq : D*R=Q*Q) :
    -excess Q ≤ ∑ i∈D.support,D.coeff i * R.coeff i := by
  have := defect_gram eq
  omega

end Green28R39
