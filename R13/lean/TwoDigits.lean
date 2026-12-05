import FifthWide
import BandPacking
import Batteries.Tactic.OpenPrivate

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R08

namespace Green28R13
open private reverse_unit_invol from BandPacking
variable {A B : Poly}

/-- A coefficient strictly between the two binary values. -/
abbrev Frac (x : ℝ) := 0 < x ∧ x < 1

theorem frac_of_nonbit {x : ℝ} (lo : 0≤x) (hi : x≤1) (bad : ¬Bit x) : Frac x :=
  ⟨lt_of_le_of_ne lo (fun e => bad (Or.inl e.symm)), lt_of_le_of_ne hi (fun e => bad (Or.inr e))⟩

theorem frac_nonbit {x : ℝ} (h : Frac x) : ¬Bit x := by
  rintro (zero | unit) <;> rcases h with ⟨lo,hi⟩ <;> linarith

theorem complementary_frac {x y : ℝ} (bits : Bit (x+y)) (frac : Frac x) (ny : 0≤y) : Frac y := by
  have lo := frac.1
  have hi := frac.2
  rcases bits with z | u
  · exfalso; linarith
  · constructor <;> linarith

theorem positive_times_frac {x y : ℝ} (pos : 0<x) (bound : x≤1) (frac : Frac y) : Frac (x*y) :=
  ⟨mul_pos pos frac.1, lt_of_le_of_lt (mul_le_mul_of_nonneg_right bound frac.1.le) (by simpa using frac.2)⟩

theorem subtract_bit {x y : ℝ} (nx : 0≤x) (by' : Bit y) (total : Bit (x+y)) : Bit x := by
  rcases by' with h | h <;> rcases total with t | t <;> unfold Bit <;> (first | left; linarith | right; linarith)

theorem first_sum (c : Normalized A B) : Bit (A.coeff 1 + B.coeff 1) := by
  simpa only [mul_coeff_one,c.a0,c.b0,one_mul,mul_one,add_comm] using c.bits 1

theorem second_sum (c : Normalized A B) : Bit (B.coeff 2 + A.coeff 1*B.coeff 1 + A.coeff 2) := by
  have h := c.bits 2
  rw [diagonal_coeff] at h
  simpa only [Finset.sum_range_succ,Finset.sum_range_zero,Nat.reduceSub,Nat.sub_zero,c.a0,c.b0,
    zero_add,one_mul,mul_one] using h

theorem kill_pair (c : Normalized A B) {n i j : Nat} (unit : B.coeff n=1)
    (pos : 0<i) (eq : i+j=n) (bj : B.coeff j≠0) : A.coeff i=0 := by
  by_contra ai
  have clash := unit_pair_unique A B c.ha c.hb c.bits 0 n i j c.a0 unit ai bj (by omega)
  omega

theorem opposite_hole (c : Normalized A B) {j : Nat} (pos : 0<j) (bj : B.coeff j≠0) :
    A.reverse.coeff j=0 := by
  by_cases inside : j≤A.natDegree
  · rw [coeff_reverse,revAt_le inside]
    by_contra ai
    have clash := unit_pair_unique A B c.ha c.hb c.bits A.natDegree 0 (A.natDegree-j) j
      c.ma.coeff_natDegree c.b0 ai bj (by omega)
    omega
  · exact coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt A.reverse_natDegree_le (by omega))

theorem swap_normalized (c : Normalized A B) : Normalized B A :=
  ⟨c.mb,c.ma,c.hb,c.ha,by simpa only [mul_comm] using c.bits,c.b0,c.a0⟩

theorem reverse_invol (B : Poly) (unit : B.coeff 0=1) : B.reverse.reverse=B :=
  reverse_unit_invol B unit

private theorem reverse_digits_of_frac (c : Normalized A B) (size : 5≤B.natDegree)
    (bad : ¬Bit (B.coeff 1)) : Bit (B.reverse.coeff 1) ∧ Bit (B.reverse.coeff 2) := by
  have fb := frac_of_nonbit (c.hb _) (c.ub _) bad
  have fa := complementary_frac (add_comm (A.coeff 1) (B.coeff 1) ▸ first_sum c) fb (c.ha 1)
  have z1 := opposite_hole (swap_normalized c) (by decide : 0<1) (ne_of_gt fa.1)
  refine ⟨Or.inl z1, ?_⟩
  by_cases zero : B.reverse.coeff 2=0
  · exact Or.inl zero
  have occupied := zero
  rw [coeff_reverse,revAt_le (by omega : 2≤B.natDegree)] at occupied
  have a2 := kill_pair c c.mb.coeff_natDegree (by decide : 0<2) (by omega : 2+(B.natDegree-2)=B.natDegree) occupied
  have h := second_sum c
  rw [a2,add_zero,add_comm] at h
  have fb2 := complementary_frac h (positive_times_frac fa.1 (c.ua 1) fb) (c.hb 2)
  have za := opposite_hole c (by decide : 0<2) (ne_of_gt fb2.1)
  simpa only [z1,za,mul_zero,add_zero] using second_sum (normalized_reverse c)

/-- One end has two binary digits in every normalized real factorization. -/
theorem two_digit_end (c : Normalized A B) (size : 5≤B.natDegree) :
    (Bit (B.coeff 1) ∧ Bit (B.coeff 2)) ∨ (Bit (B.reverse.coeff 1) ∧ Bit (B.reverse.coeff 2)) := by
  by_cases f : Bit (B.coeff 1)
  · by_cases r : Bit (B.reverse.coeff 1)
    · rcases Green28ReviewR07.second_end_bit c (by omega) with h | h
      · exact Or.inl ⟨f,h⟩
      · exact Or.inr ⟨r,by simpa only [coeff_reverse,revAt_le (by omega : 2≤B.natDegree)] using h⟩
    · have d : B.reverse.natDegree=B.natDegree := degree_reflect_unit B _ le_rfl c.b0
      have both := reverse_digits_of_frac (normalized_reverse c) (by omega) r
      exact Or.inl (by simpa only [reverse_invol B c.b0] using both)
  · exact Or.inr (reverse_digits_of_frac c size f)

end Green28R13
