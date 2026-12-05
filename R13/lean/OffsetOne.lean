import EndArithmetic
import RowsOne

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R08

namespace Green28R13
open Rows
variable {A B : Poly} {g : Nat}

theorem one_quartic (e : Ends A B g 1 4 0) : Binary B := by
  apply join_ends e _ (linear_high e (by decide))
  apply rect_low e (by decide)
  apply rect_bits e
  intro n lo hi
  rcases (show n=g+4 ∨ n=g+5 by omega) with rfl | rfl
  · exact Or.inl (rect_zero_unit e)
  have bit1 : Bit (A.coeff 1) := by
    by_contra bad
    have fb1 := complementary_frac (first_sum e.norm) (frac_of_nonbit (e.frame.ha _) (e.frame.ua _) bad) (e.frame.hb _)
    have a2 : Bit (A.coeff 2) := row14_6_full e ▸ e.frame.bf _
    have fb2 := second_frac_of_first e.norm bad a2
    have x := opposite_hole e.norm (by decide : 0<1) (ne_of_gt fb1.1)
    have y := opposite_hole e.norm (by decide : 0<2) (ne_of_gt fb2.1)
    have rev := row10_2_full e.flip
    rw [x,y,zero_mul,zero_mul,zero_add,zero_add,reverse_index e (j:=g+2) (k:=2) (by omega)] at rev
    exact frac_nonbit fb2 (rev ▸ e.flip.frame.bf _)
  exact subtract_bit (rect_nonneg e _) bit1 (row14_5_mix e ▸ e.frame.bf _)

theorem one_cubic (e : Ends A B g 1 3 1) : Binary B := by
  apply join_ends e _ (linear_high e (by decide))
  apply rect_low e (by decide)
  apply rect_bits e
  intro n lo hi
  rcases (show n=g+3 ∨ n=g+4 by omega) with rfl | rfl
  · exact subtract_bit (rect_nonneg e _) (high_one e) (row13_3_mix e ▸ e.frame.bf _)
  · exact Or.inl (rect_zero_unit e)

private theorem balanced_high (e : Ends A B g 1 2 2)
    (b1 : Bit (B.reverse.coeff 1)) (b2 : Bit (B.reverse.coeff 2)) : Binary B := by
  apply join_ends e _ (by
    intro j hj
    rcases (show j=0 ∨ j=1 ∨ j=2 by omega) with rfl | rfl | rfl
    · exact Or.inr e.flip.frame.b0
    · exact b1
    · exact b2)
  have eta := b1
  have theta := b2
  rw [reverse_index e (j:=1) (k:=g+3) (by omega)] at eta
  rw [reverse_index e (j:=2) (k:=g+2) (by omega)] at theta
  apply rect_low e (by decide)
  apply rect_bits e
  intro n lo hi
  rcases (show n=g+2 ∨ n=g+3 by omega) with rfl | rfl
  · exact subtract_bit (rect_nonneg e _) theta (row12_2_mix e ▸ e.frame.bf _)
  have total := row12_3_mix e ▸ e.frame.bf (g+3)
  have part := subtract_bit (add_nonneg (rect_nonneg e _) (mul_nonneg (e.frame.ha _) (e.frame.hb _))) eta total
  rcases theta with absent | unit
  · simpa only [absent,mul_zero,add_zero] using part
  · rw [unit,mul_one] at part
    by_cases bit : Bit (A.coeff 1)
    · exact subtract_bit (rect_nonneg e _) bit part
    have fb1 := complementary_frac (first_sum e.norm) (frac_of_nonbit (e.frame.ha _) (e.frame.ua _) bit) (e.frame.hb _)
    have hole := kill_pair e.norm unit (i:=g+1) (by omega) (by omega) (ne_of_gt fb1.1)
    exact Or.inl (by rw [row12_3_rectangle e,hole,zero_mul])

theorem one_balanced (e : Ends A B g 1 2 2) : Binary B := by
  rcases two_digit_end e.norm (by have := e.degree; have := e.size; omega) with lo | hi
  · apply (bit_reflect B _).1
    apply balanced_high e.flip
    · simpa only [reverse_invol B e.frame.b0] using lo.1
    · simpa only [reverse_invol B e.frame.b0] using lo.2
  · exact balanced_high e hi.1 hi.2

end Green28R13
