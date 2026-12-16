import Products30
import Contacts30

noncomputable section
open Polynomial Finset Green28 Green28R06 Green28R17 Green28R21 Green28R27 Green28R29
namespace Green28R30

open Green28R22 FiniteDimensional

theorem final_square {B : Poly} {f g : ℝ} {d j : ℕ}
    (pos : 0<d) (hf : f∈weightValues B) (endval : B.coeff j=g)
    (last : ∀ k∈fracs B, k≤j)
    (row : ∀ i, f*B.coeff i+g*slot B d i∈coeffSpan B) : g*g∈coeffSpan B := by
  have h:=row (d+j)
  rw [show slot B d (d+j)=g by simp [slot,endval]] at h
  have head : f*B.coeff (d+j)∈coeffSpan B:=by
    by_cases z : B.coeff (d+j)=0
    · rw [z,mul_zero];exact (coeffSpan B).zero_mem
    have o : B.coeff (d+j)=1:=by
      by_contra no
      have :=last _ (mem_fracs.mpr ⟨z,no⟩)
      omega
    rw [o,mul_one];exact inSpan_weight hf
  exact ((coeffSpan B).add_mem_iff_right head).mp h

theorem g_times_other {B : Poly} {f g : ℝ} (hg : g∈weightValues B) (ne : g≠f)
    (sq : g*g∈coeffSpan B) (i : ℕ) (diff : B.coeff i≠f) :
    g*B.coeff i∈small B f g := by
  by_cases z : B.coeff i=0
  · rw [z,mul_zero];exact (small B f g).zero_mem
  by_cases o : B.coeff i=1
  · rw [o,mul_one];exact small_linear B f g (inSpan_weight hg)
  exact small_product sq (mem_erase.mpr ⟨ne,hg⟩) (mem_erase.mpr ⟨diff,weight_member z o⟩)

/-- Even if the lagged slot is f, its two copies of fg determine fg over ℚ. -/
theorem cross_value {B : Poly} {f g : ℝ} {d : ℕ} (hg : g∈weightValues B)
    (ne : g≠f) (sq : g*g∈coeffSpan B)
    (row : ∀ i, f*B.coeff i+g*slot B d i∈coeffSpan B) :
    f*g∈small B f g := by
  obtain ⟨j,_,hj⟩:=mem_image.mp hg
  have h:=small_linear B f g (row j)
  rw [hj] at h
  by_cases e : slot B d j=f
  · rw [e] at h
    have twice : (1/2:ℚ) • (f*g+g*f)=f*g:=by
      rw [Rat.smul_def];push_cast;ring
    rw [←twice]
    exact (small B f g).smul_mem _ h
  have term : g*slot B d j∈small B f g:=by
    unfold slot at e ⊢
    split at e <;> rename_i hi
    · rw [if_pos hi];exact g_times_other hg ne sq _ e
    rw [if_neg hi,mul_zero];exact (small B f g).zero_mem
  exact ((small B f g).add_mem_iff_left term).mp h

theorem eliminate_first {B : Poly} {f g : ℝ} {d : ℕ} (hg : g∈weightValues B)
    (ne : g≠f) (sq : g*g∈coeffSpan B)
    (row : ∀ i, f*B.coeff i+g*slot B d i∈coeffSpan B) (i : ℕ) :
    f*B.coeff i∈small B f g := by
  have term : g*slot B d i∈small B f g:=by
    by_cases e : slot B d i=f
    · rw [e,mul_comm];exact cross_value hg ne sq row
    unfold slot at e ⊢
    split at e <;> rename_i hi
    · rw [if_pos hi];exact g_times_other hg ne sq _ e
    rw [if_neg hi,mul_zero];exact (small B f g).zero_mem
  exact ((small B f g).add_mem_iff_left term).mp (small_linear B f g (row i))

theorem reduced_square {B : Poly} {f g : ℝ} {d : ℕ} (hg : g∈weightValues B)
    (ne : g≠f) (sq : g*g∈coeffSpan B)
    (row : ∀ i, f*B.coeff i+g*slot B d i∈coeffSpan B) :
    coeffSpan B ^ 2 ≤ small B f g := by
  apply square_le
  intro i j
  by_cases zi : B.coeff i=0
  · rw [zi,zero_mul];exact (small B f g).zero_mem
  by_cases zj : B.coeff j=0
  · rw [zj,mul_zero];exact (small B f g).zero_mem
  by_cases oi : B.coeff i=1
  · rw [oi,one_mul];exact small_linear B f g (inSpan B j)
  by_cases oj : B.coeff j=1
  · rw [oj,mul_one];exact small_linear B f g (inSpan B i)
  by_cases ai : B.coeff i=f
  · rw [ai];exact eliminate_first hg ne sq row j
  by_cases aj : B.coeff j=f
  · rw [aj,mul_comm];exact eliminate_first hg ne sq row i
  exact small_product sq (mem_erase.mpr ⟨ai,weight_member zi oi⟩)
    (mem_erase.mpr ⟨aj,weight_member zj oj⟩)

theorem sharp_span {A B : Poly} {p r : ℕ} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A)
    (hb : Nonneg B) (bits : Binary (A*B)) (lt : p<r) (two : fracs A={p,r})
    (diff : A.coeff p≠A.coeff r) :
    finrank ℚ ↥(coeffSpan B ^ 2 : Space) ≤ (weightValues B).card*((weightValues B).card+1)/2 := by
  obtain ⟨hf,j,hj,ej,last⟩:=end_contacts ma mb ha hb bits lt two
  have hg : 1-A.coeff r∈weightValues B:=mem_image.mpr ⟨j,hj,ej⟩
  have ne : 1-A.coeff r≠1-A.coeff p:=by intro eq;apply diff;linarith only [eq]
  have row:=complement_row mb bits lt two
  have sq:=final_square (Nat.sub_pos_of_lt lt) hf ej last row
  exact (rank_le_card (reduced_square hg ne sq row)).trans (reduced_card hf hg ne)

end Green28R30
