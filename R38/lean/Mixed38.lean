import Round38

noncomputable section
open Polynomial Green28 Green28R34
namespace Green28R38

variable {A B : Poly} {a : ℝ}

/-- Only the linear coefficient is restricted on the right. The other
    two integer coordinates may be arbitrarily large in either direction. -/
theorem binary_linear (pos : 0<a) (lt : a<1) (rel : a^3+a^2=1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (right : ∀ j, LinearBit a (B.coeff j)) : Binary A ∧ Binary B := by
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
    have wide (n : ℕ) : Wide a (S.coeff n) := by
      simp only [S,coeff_down]
      exact wide_of_linear pos lt rel (hb _) (coeff_bound B A ma hb ha swap _) (right _)
    exact (exclude_wide (A:=P) (B:=S) pos lt rel sp ss bs
      (fun n => by simp only [P,coeff_down]; exact left _) wide
      ⟨j-x,by simpa only [P,coeff_down,Nat.sub_add_cancel hj] using given⟩).elim
  exact ⟨binary, binary_cofactor B A ma binary hb ha swap⟩

/-- Both extra weights may occur together, even at many positions. -/
theorem binary_mixed (pos : 0<a) (lt : a<1) (rel : a^3+a^2=1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B))
    (left : ∀ j, A.coeff j=0 ∨ A.coeff j=1 ∨ A.coeff j=a)
    (right : ∀ j, B.coeff j=0 ∨ B.coeff j=1 ∨ B.coeff j=1-a ∨
        B.coeff j=2*a^2-1 ∨ B.coeff j=a^2 ∨ B.coeff j=1-a+a^2) : Binary A ∧ Binary B :=
  binary_linear pos lt rel ma mb ha hb bits left (fun j => mixed_linear (right j))

end Green28R38
