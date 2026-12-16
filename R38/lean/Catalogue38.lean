import Fourth38

noncomputable section
open Polynomial Green28 Green28R34
namespace Green28R38

variable {t : Row} {a : ℝ} {A B : Poly} {i : ℕ}

theorem exclude35 (list : Listed i t) (ne4 : i ≠ 4) (rel : Cubic t a)
    (h : Fits t a A B) : False := by
  rcases list with h1|⟨_,rfl⟩|⟨_,rfl⟩|hm
  · exact ne4 h1.1
  · exact exclude05 rel h
  · exact impossible_of_screen h rel (independent_of_check (by rfl) rel) deep_check
  · have g := List.all_eq_true.mp remainingChecks _ hm
    simp only [Bool.and_eq_true] at g
    exact impossible_of_screen h rel (independent_of_check g.1 rel) g.2

/-- Strip the two initial strings of zeros as in R34. The palette may be
    a strict superset of the coefficients actually present. -/
theorem binary35 (list : Listed i t) (ne4 : i ≠ 4)
    (pos : 0 < a) (lt : a < 1) (rel : Cubic t a)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (right : ∀ j, RightSet t a (B.coeff j)) : Binary A ∧ Binary B := by
  let x := A.natTrailingDegree
  let y := B.natTrailingDegree
  let P := down A x
  let S := down B y
  have bs : Binary (P*S) := shiftedProduct bits
  have hp : Nonneg P := fun j => by simp only [P,coeff_down]; exact ha _
  have hs : Nonneg S := fun j => by simp only [S,coeff_down]; exact hb _
  have swap : Binary (B*A) := by rwa [mul_comm]
  have h0 : P.coeff 0 ≠ 0 := by
    simpa only [P,x,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr ma.ne_zero
  have g0 : S.coeff 0 ≠ 0 := by
    simpa only [S,y,coeff_down,Nat.zero_add] using coeff_natTrailingDegree_ne_zero.mpr mb.ne_zero
  have r0 := bs 0
  rw [mul_coeff_zero] at r0
  have up : P.coeff 0 ≤ 1 := by simp only [P,coeff_down]; exact coeff_bound A B mb ha hb bits _
  have us : S.coeff 0 ≤ 1 := by simp only [S,coeff_down]; exact coeff_bound B A ma hb ha swap _
  obtain ⟨sp,ss⟩ := one_pair (hp 0) (hs 0) up us (r0.resolve_left (mul_ne_zero h0 g0))
  have binary : Binary A := by
    intro j
    rcases left j with zero|one|given
    · exact .inl zero
    · exact .inr one
    have hj : x ≤ j := by
      by_contra h
      have z : A.coeff j = 0 := coeff_eq_zero_of_lt_natTrailingDegree (not_le.mp h)
      exact pos.ne (z.symm.trans given)
    exact (exclude35 (A:=P) (B:=S) list ne4 rel
      ⟨pos,lt,sp,ss,hp,hs,bs,fun n => by simp only [P,coeff_down]; exact left _,
        fun n => by simp only [S,coeff_down]; exact right _,
        ⟨j-x,by simpa only [P,coeff_down,Nat.sub_add_cancel hj] using given⟩⟩).elim
  exact ⟨binary, binary_cofactor B A ma binary hb ha swap⟩

/-- Row 5 in the original weights. -/
theorem binary05 (pos : 0<a) (lt : a<1) (rel : Cubic row05 a)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (right : ∀ j, RightSet row05 a (B.coeff j)) : Binary A ∧ Binary B :=
  binary35 (i:=5) (.inr (.inl ⟨rfl,rfl⟩)) (by decide) pos lt rel ma mb ha hb bits left right

end Green28R38
