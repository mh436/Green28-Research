import Integral38

noncomputable section
open Polynomial Finset Green28R34
namespace Green28R38

def BitsZ (P : ZP) : Prop := ∀ i, P.coeff i=0 ∨ P.coeff i=1

theorem bits_energy {f : ZP} (b : BitsZ f) {m : ℕ} (hm : f.natDegree≤m) :
    (f*reflect m f).coeff m = f.eval 1 := by
  rw [dot_at,int_mass f hm]
  apply sum_congr rfl
  intro i _
  rcases b i with h|h <;> simp [h]

/-- Swap the two second factors after reversing at a common width.
    This preserves the diagonal energies and creates two cross terms. -/
theorem patch (f g h t : ZP) {m : ℕ} (hf : f.natDegree≤m) (hg : g.natDegree≤m)
    (hh : h.natDegree≤m) (ht : t.natDegree≤m) :
    ∃ Z : ZP, Z.natDegree≤m+m ∧ Z.eval 1=(f*h).eval 1+(g*t).eval 1 ∧
      Z*reflect (m+m) Z =
        (f*h)*reflect (m+m) (f*h) + (g*t)*reflect (m+m) (g*t) +
        (f*g)*reflect (m+m) (h*t) + (h*t)*reflect (m+m) (f*g) := by
  refine ⟨f*reflect m h+t*reflect m g,?_,?_,?_⟩
  · exact natDegree_add_le _ _ |>.trans (max_le
      (natDegree_mul_le.trans (add_le_add hf (back_deg h hh)))
      (natDegree_mul_le.trans (add_le_add ht (back_deg g hg))))
  · rw [eval_add,eval_mul,eval_mul,back_one h hh,back_one g hg,eval_mul,eval_mul]
    ring
  · rw [reflect_add,reflect_mul _ _ hf (back_deg h hh),reflect_mul _ _ ht (back_deg g hg),
        back_twice,back_twice,reflect_mul _ _ hf hh,reflect_mul _ _ hg ht,
        reflect_mul _ _ hh ht,reflect_mul _ _ hf hg]
    ring

/-- Every integral factorization of the product of two binary polynomials
    has nonnegative coefficient inner product. Neither factor must be positive. -/
theorem gram_nonneg {D R P Q : ZP} (eq : D*R=P*Q) (pb : BitsZ P) (qb : BitsZ Q) :
    0 ≤ ∑ i∈D.support,D.coeff i * R.coeff i := by
  by_cases ne : D=0
  · simp [ne]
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
  rw [mz,zz,coeff_add,coeff_add,coeff_add,bits_energy pb pd,bits_energy qb qd,
      dot_at,dot_at] at e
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

end Green28R38
