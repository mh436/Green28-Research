import EndArithmetic
import RowsTwo

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R08

namespace Green28R13
open Rows
variable {A B : Poly} {g : Nat}

/-- The last two diagonals of a cubic prefix have different exterior terms. -/
theorem two_cubic (e : Ends A B g 2 3 0) : Binary B := by
  apply join_ends e _ (linear_high e (by decide))
  apply rect_low e (by decide)
  apply rect_bits e
  intro n lo hi
  rcases (show n=g+3 ∨ n=g+4 ∨ n=g+5 by omega) with rfl | rfl | rfl
  · exact Or.inl (rect_zero_unit e)
  · by_cases bit : Bit (A.coeff 1)
    · exact subtract_bit (rect_nonneg e _) bit (row23_4_mix e ▸ e.frame.bf _)
    have fb1 := complementary_frac (first_sum e.norm) (frac_of_nonbit (e.frame.ha _) (e.frame.ua _) bit) (e.frame.hb 1)
    have za := no_pair_at_top e (i:=g+2) (by omega) (by omega) (ne_of_gt fb1.1)
    have bit2 : Bit (A.coeff 2) := by
      simpa only [row23_5_full e,za,zero_mul,zero_add] using e.frame.bf (g+5)
    have fb2 := second_frac_of_first e.norm bit bit2
    have zb := no_pair_at_top e (i:=g+1) (by omega) (by omega) (ne_of_gt fb2.1)
    exact Or.inl (by rw [row23_4_rectangle e,za,zb,zero_mul,zero_mul,zero_add])
  · by_cases bit : Bit (A.coeff 2)
    · exact subtract_bit (rect_nonneg e _) bit (row23_5_mix e ▸ e.frame.bf _)
    by_cases hole : A.coeff (g+2)=0
    · exact Or.inl (by rw [row23_5_rectangle e,hole,zero_mul])
    have b1 : B.coeff 1=0 := by
      by_contra nz
      exact hole (no_pair_at_top e (by omega) (by omega) nz)
    have a1 : Bit (A.coeff 1) := by simpa only [b1,add_zero] using first_sum e.norm
    have sum : Bit (A.coeff 2+B.coeff 2) := by simpa only [b1,mul_zero,add_zero,zero_add,add_comm] using second_sum e.norm
    have fb2 := complementary_frac sum (frac_of_nonbit (e.frame.ha _) (e.frame.ua _) bit) (e.frame.hb _)
    have zb := no_pair_at_top e (i:=g+1) (by omega) (by omega) (ne_of_gt fb2.1)
    have prod := positive_times_frac (lt_of_le_of_ne (e.frame.ha _) (Ne.symm hole)) (e.frame.ua _) fb2
    have total : Bit (A.coeff (g+2)*B.coeff 2 + A.coeff 1) := by
      simpa only [row23_4_full e,zb,zero_mul,add_zero] using e.frame.bf (g+4)
    exact (frac_nonbit prod (subtract_bit prod.1.le a1 total)).elim

theorem two_quadratic (e : Ends A B g 2 2 1) : Binary B := by
  apply join_ends e _ (linear_high e (by decide))
  apply rect_low e (by decide)
  apply rect_bits e
  intro n lo hi
  rcases (show n=g+2 ∨ n=g+3 ∨ n=g+4 by omega) with rfl | rfl | rfl
  · exact subtract_bit (rect_nonneg e _) (high_one e) (row22_2_mix e ▸ e.frame.bf _)
  · exact Or.inl (rect_zero_unit e)
  · rcases high_one e with absent | unit
    · by_cases bit : Bit (A.coeff 1)
      · have eq := row22_4_mix e
        rw [absent,mul_zero,add_zero] at eq
        exact subtract_bit (rect_nonneg e _) bit (eq ▸ e.frame.bf _)
      have fb1 := complementary_frac (first_sum e.norm) (frac_of_nonbit (e.frame.ha _) (e.frame.ua _) bit) (e.frame.hb _)
      have za := no_pair_at_top e (i:=g+2) (by omega) (by omega) (ne_of_gt fb1.1)
      exact Or.inl (by rw [row22_4_rectangle e,za,zero_mul])
    · have za := kill_pair e.norm unit (i:=g+2) (j:=0) (by omega) (by omega) (e.frame.b0 ▸ one_ne_zero)
      exact Or.inl (by rw [row22_4_rectangle e,za,zero_mul])

end Green28R13
