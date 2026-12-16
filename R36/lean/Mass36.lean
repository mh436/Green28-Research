import Jump36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {S : Poly} {h p d : ℕ}

def mass (S : Poly) : ℝ := ∑ i ∈ S.support, |S.coeff i|

theorem massLower (S : Poly) (s : Finset ℕ) :
    (∑ i ∈ s, |S.coeff i|) ≤ mass S := by
  unfold mass
  have e : (∑ i ∈ S.support, |S.coeff i|)=∑ i ∈ s ∪ S.support, |S.coeff i| := by
    apply sum_subset subset_union_right
    intro i _ out
    rw [(not_ne_iff.mp (mt mem_support_iff.mpr out)),abs_zero]
  rw [e]
  exact sum_le_sum_of_subset_of_nonneg subset_union_left (fun _ _ _ => abs_nonneg _)

theorem massNegative (si : IntegerPoly S) (pos : 0<S.eval 1)
    {i : ℕ} (neg : S.coeff i<0) : 1-2*S.coeff i≤mass S := by
  have e : S.eval 1=∑ j∈S.support,S.coeff j := by
    simp only [eval_eq_sum,Polynomial.sum_def,one_pow,mul_one]
  have ge : 1≤S.eval 1 := by
    choose z hz using si
    have cast : S.eval 1=((∑ j∈S.support,z j : ℤ):ℝ) := by
      rw [e,Int.cast_sum];exact sum_congr rfl (fun j _ => hz j)
    rw [cast] at pos ⊢
    norm_cast at pos ⊢
  have mem := mem_support_iff.mpr neg.ne
  rw [e,←sum_erase_add _ _ mem] at ge
  rw [mass,←sum_erase_add _ _ mem,abs_of_neg neg]
  have cmp : (∑ j∈S.support.erase i,S.coeff j)≤∑ j∈S.support.erase i,|S.coeff j| :=
    sum_le_sum (fun _ _ => le_abs_self _)
  linarith only [ge,cmp]

theorem Jump.notBinary (j : Jump S h p) (hh : 2≤h) : ¬Binary S := by
  intro b
  have ge : (2:ℝ)≤h := by exact_mod_cast hh
  rcases j with ⟨i,_,x⟩|⟨r,_,_,_,x⟩
  · rcases x with l|l <;> rcases b i with e|e <;> linarith
  rcases b p with f|f <;> rcases b (p+r) with g|g <;> rw [f,g] at x <;> norm_num at x <;> linarith

theorem Jump.two (j : Jump S h p) (hh : 2≤h) (s0 : S.coeff 0=1)
    (ms : S.Monic) : 2≤S.natDegree := by
  by_contra! lt
  apply j.notBinary hh
  intro i
  by_cases e : i=0
  · exact Or.inr (e ▸ s0)
  rcases lt_or_ge S.natDegree i with l|l
  · exact Or.inl (coeff_eq_zero_of_natDegree_lt l)
  exact Or.inr (by rw [show i=S.natDegree by omega,ms.coeff_natDegree])

theorem Jump.weight (j : Jump S h p) (hh : 2≤h) (small : S.natDegree<h)
    (s0 : S.coeff 0=1) (ms : S.Monic) (si : IntegerPoly S) (eval : 0<S.eval 1) :
    (h:ℝ)+2≤mass S := by
  have two := j.two hh s0 ms
  have ge : (3:ℝ)≤h := by exact_mod_cast (show 3≤h by omega)
  rcases j with ⟨i,ip,ne|big⟩|⟨r,rp,lt,one,sep⟩
  · have low := massNegative si eval (show S.coeff i<0 by linarith)
    linarith
  · have mid : i≠S.natDegree := by
      intro e; rw [e,ms.coeff_natDegree] at big; linarith
    have l := massLower S {0,i,S.natDegree}
    rw [sum_insert (by simp;omega),sum_insert (by simp [mid]),sum_singleton,
        s0,ms.coeff_natDegree,abs_one] at l
    linarith [le_abs_self (S.coeff i)]
  have l := massLower S {0,r,p,p+r}
  rw [sum_insert (by simp;omega),sum_insert (by simp;omega),sum_insert (by simp;omega),
      sum_singleton,s0,one,abs_one] at l
  linarith [abs_sub (S.coeff p) (S.coeff (p+r))]

end Green28R36
