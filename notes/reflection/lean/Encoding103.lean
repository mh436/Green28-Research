import Labels103
noncomputable section
open Polynomial Finset G103.Poly
namespace G103.Label

def encoding (q : ℤ → ℝ) (b e : ℤ) : RP :=
  ∑ i ∈ range (off b e+1), monomial i (q (b+i))
variable {l b e : ℤ} {S : Finset ℤ} {q : ℤ → ℝ}

theorem read_q (supp : ∀ x, q x ≠ 0 → b ≤ x ∧ x ≤ e) (i : ℕ) :
    (encoding q b e).coeff i = q (b+i) := by
  rw [encoding,finset_sum_coeff]
  simp only [coeff_monomial]
  by_cases h : i ∈ range (off b e+1)
  · simp [h]
  · have z : q (b+i)=0 := by
      by_contra nz
      have v := (supp _ nz).2
      have hi := Int.toNat_le_toNat (sub_le_sub_right v b)
      exact h (mem_range.mpr (Nat.lt_succ_of_le (by simpa [off] using hi)))
    simp [h,z]

def readAt (S : Finset ℤ) (q : ℤ → ℝ) (z : ℤ) := ∑ i ∈ S, q (z-i)

theorem sum_conv (lo : ∀ x ∈ S, l ≤ x)
    (supp : ∀ x, q x ≠ 0 → b ≤ x ∧ x ≤ e) (n : ℕ) :
    (liftR (indic l S)*encoding q b e).coeff n = readAt S q (l+b+n) := by
  rw [indic,conv (mask_bits _),cells,mask_support]
  calc
    _ = ∑ j ∈ shifts l S, q (b+n-j) := by
      have sub : ((shifts l S).filter (fun j => j ≤ n)) ⊆ shifts l S := filter_subset _ _
      rw [←sum_subset sub (f:=fun j : ℕ => q (b+n-j)) (by
        intro j hj nj
        by_contra nz
        have h := (supp _ nz).1
        exact nj (mem_filter.mpr ⟨hj,by omega⟩))]
      apply Finset.sum_congr rfl
      intro j hj
      have jn := (mem_filter.mp hj).2
      rw [read_q supp,show b+((n-j:ℕ):ℤ)=b+n-j by omega]
    _ = _ := by
      rw [shifts,Finset.sum_image (off_inj lo),readAt]
      apply Finset.sum_congr rfl
      intro x hx
      rw [off_cast (lo x hx)]
      congr 1;ring
end G103.Label
