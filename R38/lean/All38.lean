import Both38

noncomputable section
open Polynomial Green28 Green28R34
namespace Green28R38
variable {t : Row} {a : ℝ} {A B : Poly} {i : ℕ}

theorem exclude36 (list : Listed i t) (rel : Cubic t a) (h : Fits t a A B) : False := by
  rcases list with ⟨_,rfl⟩|⟨_,rfl⟩|⟨_,rfl⟩|hm
  · exact exclude04 rel h
  · exact exclude_both (.inr rfl) rel h
  · exact impossible_of_screen h rel (independent_of_check (by rfl) rel) deep_check
  · have g := List.all_eq_true.mp remainingChecks _ hm
    simp only [Bool.and_eq_true] at g
    exact impossible_of_screen h rel (independent_of_check g.1 rel) g.2

/-- The full fixed list. Strip both initial zero strings as in R34. -/
theorem binary36 (list : Listed i t)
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
    exact (exclude36 (A:=P) (B:=S) list rel
      ⟨pos,lt,sp,ss,hp,hs,bs,fun n => by simp only [P,coeff_down]; exact left _,
        fun n => by simp only [S,coeff_down]; exact right _,
        ⟨j-x,by simpa only [P,coeff_down,Nat.sub_add_cancel hj] using given⟩⟩).elim
  exact ⟨binary, binary_cofactor B A ma binary hb ha swap⟩

/-- Expanded real-weight version for the last two palettes. Set extra to
    false for 4 and true for 5. The choice is global for the whole polynomial. -/
theorem real_last_two (extra : Bool) (pos : 0<a) (lt : a<1) (rel : a^3+a^2=1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B))
    (left : ∀ j, A.coeff j=0 ∨ A.coeff j=1 ∨ A.coeff j=a)
    (right : ∀ j, B.coeff j=0 ∨ B.coeff j=1 ∨ B.coeff j=1-a ∨ B.coeff j=2*a^2-1 ∨
       B.coeff j=(if extra then 1-a+a^2 else a^2)) : Binary A ∧ Binary B := by
  have tab : Listed (if extra then 5 else 4) (if extra then row05 else row04) := by
    cases extra
    · exact .inl ⟨rfl,rfl⟩
    · exact .inr (.inl ⟨rfl,rfl⟩)
  refine binary36 tab pos lt ?_ ma mb ha hb bits left ?_
  · cases extra <;> norm_num [Cubic,row04,row05] <;> linarith
  · intro j
    rcases right j with h|h|h|h|h
    · exact .inl h
    · exact .inr (.inl h)
    · exact .inr (.inr (.inl h))
    · refine .inr (.inr (.inr (.inl ?_)))
      rw [h]
      cases extra <;> norm_num [row04,row05] <;> ring
    · refine .inr (.inr (.inr (.inr ?_)))
      rw [h]
      cases extra <;> norm_num [row04,row05]
      ring

end Green28R38
