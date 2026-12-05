import BandPacking

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04
open scoped Classical

namespace Green28ReviewR09

/-- A nonzero packed coefficient comes from an occupied row, even if rows overlap. -/
private theorem source_of_packed {P : Columns} {s n : ℕ}
    (nz : (packColumns s P).coeff n ≠ 0) :
    ∃ i r, (P.coeff i).coeff r ≠ 0 ∧ s*i+r=n := by
  classical
  by_contra no
  apply nz
  rw [packColumns,eval_eq_sum_range' (Nat.lt_succ_self P.natDegree),finset_sum_coeff]
  apply Finset.sum_eq_zero
  intro i _
  simp only [← pow_mul,coeff_mul_X_pow']
  split
  · rename_i le
    by_contra occupied
    exact no ⟨i,n-s*i,occupied,by omega⟩
  · rfl

/-- The occupied-row identity from R04 BandPacking, exposed here for an
    index-dependent gap. The original private proof is adapted under MIT. -/
private theorem occupied_coeff {P : Columns} {s i r : ℕ}
    (faith : RowFaithful P s) (nz : (P.coeff i).coeff r ≠ 0) :
    (packColumns s P).coeff (s*i+r)=(P.coeff i).coeff r := by
  classical
  have pnz : P.coeff i≠0 := by intro z; simp [z] at nz
  have lim := le_natDegree_of_ne_zero pnz
  rw [packColumns,eval_eq_sum_range' (Nat.lt_succ_self P.natDegree),finset_sum_coeff]
  rw [Finset.sum_eq_single i]
  · simp only [← pow_mul,coeff_mul_X_pow',if_pos (Nat.le_add_right _ _),Nat.add_sub_cancel_left]
  · intro j _ ji
    simp only [← pow_mul,coeff_mul_X_pow']
    split
    · rename_i le
      by_contra occupied
      exact ji (faith j _ i r occupied nz (by omega))
    · rfl
  · intro outside
    exact False.elim (outside (Finset.mem_range.mpr (by omega)))

private theorem packed_degree {P : Columns} {s N i t : ℕ}
    (faith : RowFaithful P s) (top : (P.coeff i).coeff t ≠ 0) (idx : s*i+t=N)
    (upper : ∀ i r, (P.coeff i).coeff r ≠ 0 → s*i+r≤N) :
    (packColumns s P).natDegree = N := by
  apply natDegree_eq_of_le_of_coeff_ne_zero
  · apply natDegree_le_iff_coeff_eq_zero.mpr
    intro j hj
    by_contra nz
    obtain ⟨a,r,occupied,eq⟩ := source_of_packed nz
    have h := upper a r occupied
    omega
  · rw [← idx,occupied_coeff faith top]
    exact top

/-- A gap at the original stride gives zero coefficients at 13, 14 and 15
    at stride four, provided every occupied product-row offset is at most eight. -/
theorem fourth_packed_gap (P : Columns) (g : ℕ) (hg : 5≤g)
    (faith : RowFaithful P g)
    (offset : ∀ i r, (P.coeff i).coeff r ≠ 0 → r≤8)
    (gap : ∀ n, (packColumns g P).coeff n ≠ 0 → n≤2*g+4 ∨ 3*g+4≤n) :
    ∀ n, (packColumns 4 P).coeff n ≠ 0 → n≤12 ∨ 16≤n := by
  intro n nz
  obtain ⟨i,r,occupied,rfl⟩ := source_of_packed nz
  have bound := offset i r occupied
  have original := gap (g*i+r) (by rwa [occupied_coeff faith occupied])
  by_cases middle : i=2 ∨ i=3
  · rcases middle with rfl | rfl <;> omega
  · omega

/-- With the endpoints and row bounds from the R04 tight packing, the two
    compressed degrees are exact. In particular their sum is 28. -/
theorem fourth_packed_degrees (P Q : Columns) (p q qr u : ℕ)
    (qu : q≤u) (room : u+p+qr≤4)
    (a_shape : ∀ i r, (P.coeff i).coeff r ≠ 0 → TightA 4 p q qr u i r)
    (b_shape : ∀ i r, (Q.coeff i).coeff r ≠ 0 → TightB 4 p q qr i r)
    (a_top : (P.coeff 3).coeff (4+p) ≠ 0) (b_top : (Q.coeff 2).coeff (4-p) ≠ 0)
    (fa : RowFaithful P 4) (fb : RowFaithful Q 4) :
    (packColumns 4 P).natDegree=16+p ∧ (packColumns 4 Q).natDegree=12-p := by
  constructor
  · apply packed_degree fa a_top (by omega : 4*3+(4+p)=16+p)
    intro i r nz
    rcases a_shape i r nz with h|h|h|h <;> omega
  · apply packed_degree fb b_top (by omega : 4*2+(4-p)=12-p)
    intro i r nz
    rcases b_shape i r nz with h|h|h <;> omega

/-- Every occupied product-row offset satisfies the bound needed for
    fourth_packed_gap when the factors obey R04's tight row geometry. -/
theorem fourth_product_offset (P Q : Columns) (p q qr u : ℕ)
    (qu : q≤u) (room : u+p+qr≤4)
    (a_shape : ∀ i r, (P.coeff i).coeff r ≠ 0 → TightA 4 p q qr u i r)
    (b_shape : ∀ i r, (Q.coeff i).coeff r ≠ 0 → TightB 4 p q qr i r) :
    ∀ m r, ((P*Q).coeff m).coeff r ≠ 0 → r≤8 := by
  intro m r nz
  by_contra large
  apply nz
  rw [coeff_mul,finset_sum_coeff]
  apply Finset.sum_eq_zero
  rintro ⟨a,b⟩ _
  rw [coeff_mul]
  apply Finset.sum_eq_zero
  rintro ⟨i,j⟩ ij
  by_cases ai : (P.coeff a).coeff i=0
  · simp [ai]
  · have bj : (Q.coeff b).coeff j=0 := by
      by_contra nonzero
      have offset := band_full_margin 4 p q qr u a b i j (by omega)
        (a_shape a i ai) (b_shape b j nonzero)
      have sum := Finset.mem_antidiagonal.mp ij
      omega
    simp [bj]

#print axioms fourth_packed_gap
#print axioms fourth_product_offset
#print axioms fourth_packed_degrees

end Green28ReviewR09
