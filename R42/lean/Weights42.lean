import Binary42

noncomputable section
open Polynomial Finset Green28 Green28R29 Green28R34 Green28R38 Green28R39 Green28R40 Green28R41
namespace Green28R42

variable {a : ℝ} {A B : Poly} {u : Input a A B} {g : Shape u} {t : Row}

/-- Distinct positive coefficient values. Repeated copies count once. -/
def positiveWeights (P : Poly) : Finset ℝ :=
  (P.support.filter (fun i => 0<P.coeff i)).image P.coeff

theorem strict_card (ma : A.Monic) :
    (strictValues A).card+1 ≤ (positiveWeights A).card := by
  have one : (1:ℝ)∈positiveWeights A := by
    have h : A.coeff A.natDegree=1 := ma
    exact mem_image.mpr ⟨A.natDegree,mem_filter.mpr
      ⟨mem_support_iff.mpr (by rw [h];exact one_ne_zero),by rw [h];exact zero_lt_one⟩,h⟩
  have s : strictValues A ⊆ positiveWeights A := by
    intro x hx
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hx
    obtain ⟨m,h,_⟩ := mem_filter.mp hi
    exact mem_image.mpr ⟨i,mem_filter.mpr ⟨m,h⟩,rfl⟩
  have no : (1:ℝ)∉strictValues A := by
    intro h
    obtain ⟨i,hi,e⟩ := mem_image.mp h
    exact (mem_filter.mp hi).2.2.ne e
  rw [←card_insert_of_not_mem no]
  exact card_le_card (insert_subset_iff.mpr ⟨one,s⟩)

theorem binary_one_three (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (low : (strictValues A).card≤1)
    (high : (strictValues B).card≤3) : Binary A ∧ Binary B := by
  by_cases bin : Binary A
  · have sw : Binary (B*A) := by rwa [mul_comm]
    exact ⟨bin,binary_cofactor B A ma bin hb ha sw⟩
  have exists_bad : ∃ i, A.coeff i≠0 ∧ A.coeff i≠1 := by
    by_contra h
    push_neg at h
    exact bin (fun i => or_iff_not_imp_left.mpr (h i))
  obtain ⟨i,x,y⟩ := exists_bad
  have strict (j : ℕ) (z : A.coeff j≠0) (o : A.coeff j≠1) : A.coeff j ∈ strictValues A :=
    mem_image.mpr ⟨j,mem_filter.mpr ⟨mem_support_iff.mpr z,
      lt_of_le_of_ne (ha j) z.symm,lt_of_le_of_ne (coeff_bound A B mb ha hb bits j) o⟩,rfl⟩
  apply binary_three (lt_of_le_of_ne (ha i) x.symm)
    (lt_of_le_of_ne (coeff_bound A B mb ha hb bits i) y) ma mb ha hb bits _ high
  intro j
  by_cases z : A.coeff j=0
  · exact .inl z
  by_cases o : A.coeff j=1
  · exact .inr (.inl o)
  exact .inr (.inr (card_le_one_iff.mp low (strict j z o) (strict i x y)))

/-- At most two and four positive weights. The sizes of the supports and
    the numbers of representations of product exponents are unrestricted. -/
theorem binary_two_four (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (two : (positiveWeights A).card≤2)
    (four : (positiveWeights B).card≤4) : Binary A ∧ Binary B :=
  binary_one_three ma mb ha hb bits (by have := strict_card ma;omega) (by have := strict_card mb;omega)

theorem binary_four_two (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (four : (positiveWeights A).card≤4)
    (two : (positiveWeights B).card≤2) : Binary A ∧ Binary B :=
  (binary_two_four mb ma hb ha (by rwa [mul_comm]) two four).symm

end Green28R42
