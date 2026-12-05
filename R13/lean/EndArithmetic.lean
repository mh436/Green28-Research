import EndCover

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R08

namespace Green28R13
variable {A B : Poly} {g a u z : Nat}

theorem second_frac_of_first (c : Normalized A B) (bad : ¬Bit (A.coeff 1)) (bit : Bit (A.coeff 2)) :
    Frac (B.coeff 2) := by
  have fa := frac_of_nonbit (c.ha _) (c.ua _) bad
  have fb := complementary_frac (first_sum c) fa (c.hb 1)
  have prod := positive_times_frac fa.1 (c.ua _) fb
  have sum := subtract_bit (add_nonneg (c.hb 2) prod.1.le) bit (second_sum c)
  rw [add_comm] at sum
  exact complementary_frac sum prod (c.hb 2)

theorem reverse_index (e : Ends A B g a u z) {j k : Nat} (eq : j+k=g+u+z) :
    B.reverse.coeff j=B.coeff k := by
  have d := e.degree
  rw [coeff_reverse,revAt_le (by omega),show B.natDegree-j=k by omega]

theorem high_one (e : Ends A B g a u 1) : Bit (B.coeff (g+u)) := by
  have h := linear_high e le_rfl 1 le_rfl
  rwa [reverse_index e (j:=1) (k:=g+u) (by omega)] at h

theorem no_pair_at_top (e : Ends A B g a u z) {i j : Nat} (pos : 0<i)
    (eq : i+j=g+u+z) (bj : B.coeff j≠0) : A.coeff i=0 :=
  kill_pair e.norm e.top pos eq bj

/-- Remove a nonnegative integral contribution from a binary diagonal. -/
def Weight (x : ℝ) : Prop := ∃ n : Nat, x=n

theorem weight_bit {x : ℝ} (b : Bit x) : Weight x := by
  rcases b with h | h
  · exact ⟨0,by simpa using h⟩
  · exact ⟨1,by simpa using h⟩

theorem weight_mul {x y : ℝ} (a : Weight x) (b : Weight y) : Weight (x*y) := by
  obtain ⟨i,rfl⟩ := a
  obtain ⟨j,rfl⟩ := b
  exact ⟨i*j,(Nat.cast_mul i j).symm⟩

theorem weight_add {x y : ℝ} (a : Weight x) (b : Weight y) : Weight (x+y) := by
  obtain ⟨i,rfl⟩ := a
  obtain ⟨j,rfl⟩ := b
  exact ⟨i+j,(Nat.cast_add i j).symm⟩

theorem subtract_weight {x y : ℝ} (nx : 0≤x) (wy : Weight y) (h : Bit (x+y)) : Bit x := by
  obtain ⟨n,rfl⟩ := wy
  cases n with
  | zero => simpa using h
  | succ n =>
    cases n with
    | zero => exact subtract_bit nx (Or.inr (by norm_num)) h
    | succ n =>
      have hn : (0:ℝ)≤n := Nat.cast_nonneg _
      rcases h with h | h <;> push_cast at h <;> exfalso <;> linarith only [h,nx,hn]

end Green28R13
