import Integral36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B g U V S P : Poly} {h p t d i j r k : ℕ} {φ : Form}

/-- If the nonconstant coordinates agree, their difference is the level-zero difference. -/
theorem differenceAt (H : Normalized A B) (L : Ends A U V p t)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    (same : ∀ k, 0<k → k≤h →
      (track B (A.coeff p) h φ k).coeff i=(track B (A.coeff p) h φ k).coeff j) :
    B.coeff i-B.coeff j=(track B (A.coeff p) h φ 0).coeff i -
      (track B (A.coeff p) h φ 0).coeff j := by
  let a := A.coeff p
  let x := B.coeff i-B.coeff j
  let c := φ (a^h*x)
  have sub (k : ℕ) (y z : ℝ) : label a h φ k (y-z)=label a h φ k y-label a h φ k z := by
    simp only [label,mul_sub,map_sub,Rat.cast_sub]
  have val : label a h φ 0 x=(c:ℝ) := rfl
  have mem : x-(c:ℝ)∈coeffField A := by
    rw [common_field H.ma H.mb H.bits]
    exact (coeffField B).sub_mem ((coeffField B).sub_mem (coeff_in_field B i)
      (coeff_in_field B j)) ((coeffField B).algebraMap_mem c)
  change x=label a h φ 0 (B.coeff i)-label a h φ 0 (B.coeff j)
  rw [←sub,show B.coeff i-B.coeff j=x from rfl,val]
  apply sub_eq_zero.mp
  apply detect H L.toLine degree top mem
  intro k hk
  have z : label a h φ (h-k) (x-(c:ℝ))=0 := by
    rw [sub,labelRat]
    rcases hk.eq_or_lt with e|l
    · rw [e,tsub_self,val,startUnit top,mul_one,sub_self]
    have nil : label a h φ (h-k) x=0 := by
      dsimp only [x]
      rw [sub,sub_eq_zero]
      exact same _ (by omega) (by omega)
    rw [nil,labelUnit top (by omega) (by omega),mul_zero,sub_zero]
  unfold label at z
  rw [show h-(h-k)=k by omega] at z
  exact_mod_cast z

theorem Split.zeroRow (s : Split A B U V p t h d φ g P S) :
    track B (A.coeff p) h φ 0=P^h*S := by
  rw [s.rows 0 (Nat.zero_le h),pow_zero,one_mul,Nat.sub_zero]

theorem Split.oneRow (s : Split A B U V p t h d φ g P S) (pos : 0<h) (r : ℕ) :
    (track B (A.coeff p) h φ 1).coeff (p+r)= -(P^(h-1)*S).coeff r := by
  rw [s.rows 1 pos,pow_one,mul_assoc,Z,neg_mul,coeff_neg,shift_read]

theorem laterBlank (H : Normalized A B) (L : Ends A U V p t) (top : Top (A.coeff p) h φ)
    (lt : i<2*p) (kp : 2≤k) (kh : k≤h) :
    (track B (A.coeff p) h φ k).coeff i=0 :=
  (rays H L top kh).low i (lt_of_lt_of_le lt (Nat.mul_le_mul_right p kp))

end Green28R36
