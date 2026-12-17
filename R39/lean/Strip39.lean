import Coordinate39

noncomputable section
open Polynomial Green28 Green28R34 Green28R38
namespace Green28R39

variable {A B : Poly} {a : ℝ}

variable {k m l : ℤ}

/-- Cubic coefficient criterion for the full monic real factorization. -/
theorem binary_band (pos : 0<a) (lt : a<1)
    (rel : a^3+k*a^2+m*a+l=0) (ind : Independent3 a)
    (big : 1<(m:ℝ)+a^2) (lo : -((m:ℝ)+a^2)<k-a)
    (hi : (k:ℝ)-a<1+((m:ℝ)+a^2))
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
    let t : Row := ⟨l,m,k,0,0,0,0,0,0⟩
    have box (i : ℕ) : 0≤S.coeff i ∧ S.coeff i≤1 := by
      refine ⟨hs i,?_⟩
      simp only [S,coeff_down]
      exact coeff_bound B A ma hb ha swap _
    exact (exclude_cubic (t:=t) (A:=P) (B:=S) pos lt rel ind big lo hi box sp ss bs
      (fun n => by simp only [P,coeff_down]; exact left _)
      (fun n => by simp only [S,coeff_down]; exact right _)
      ⟨j-x,by simpa only [P,coeff_down,Nat.sub_add_cancel hj] using given⟩).elim
  exact ⟨binary, binary_cofactor B A ma binary hb ha swap⟩

/-- A full integer strip, including negative k. -/
theorem binary_strip (pos : 0<a) (lt : a<1)
    (rel : a^3+k*a^2+m*a+l=0) (ind : Independent3 a)
    (big : 1≤m) (lo : 1-m≤k) (hi : k≤m+1)
    (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (left : ∀ j, LeftSet a (A.coeff j))
    (right : ∀ j, LinearBit a (B.coeff j)) : Binary A ∧ Binary B := by
  have hb' : (1:ℝ)≤m := by exact_mod_cast big
  have hl : (1:ℝ)-m≤k := by exact_mod_cast lo
  have hh : (k:ℝ)≤m+1 := by exact_mod_cast hi
  exact binary_band pos lt rel ind (by linarith [sq_pos_of_pos pos])
    (by linarith [sq_nonneg a]) (by linarith [sq_nonneg a]) ma mb ha hb bits left right

end Green28R39
