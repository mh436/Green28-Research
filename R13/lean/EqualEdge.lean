import EndArithmetic
import RowsZero

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R08

namespace Green28R13
variable {A B : Poly} {g u z : Nat}

/-- At p=g the sole possibly shared degree is g+u. A binary edge suffices,
including when the short-prefix degree bound is five. -/
theorem equal_rectangle (e : Ends A B g 0 u z) (edge : Bit (B.coeff (g+u))) :
    Binary (rect A B g u) := by
  apply rect_bits e
  intro n lo hi
  have eq : n=g+u := by omega
  subst n
  rcases edge with zero | unit
  · have ident := retained_coefficient A B (·≤g) (·≤u) (g+u) (by
      intro i j ij ai bj
      have al := first_A_band e.frame i ai
      have bl := e.band j bj
      have ne : j≠g+u := fun r => bj (r ▸ zero)
      have := e.size
      have := e.widths
      constructor <;> omega)
    exact ident ▸ e.frame.bf _
  · exact Or.inl (Green28R12.window_unit_contact e.norm _ g u (by have := e.size; omega) unit).2

private theorem equal_from_far (e : Ends A B g 0 u z) (ul : u≤4) (zl : z≤4) (edge : Bit (B.coeff (g+u))) :
    Binary B := by
  have entire := equal_rectangle e edge
  have near := rect_edge e entire
  have far : Bit (B.reverse.coeff (g+z)) := by rwa [reverse_index e (k:=u) (by omega)]
  have high := rect_low e.flip zl (equal_rectangle e.flip far)
  exact join_ends e (rect_low e ul entire) (fun j hj => by simpa only [coeff_cut,if_pos hj] using high j)

theorem equal_from_either (e : Ends A B g 0 u z) (ul : u≤4) (zl : z≤4)
    (edge : Bit (B.coeff u) ∨ Bit (B.coeff (g+u))) : Binary B := by
  rcases edge with lo | hi
  · have far : Bit (B.reverse.coeff (g+z)) := by rwa [reverse_index e (k:=u) (by omega)]
    exact (bit_reflect B _).1 (equal_from_far e.flip zl ul far)
  · exact equal_from_far e ul zl hi

theorem equal_four_one (e : Ends A B g 0 4 1) : Binary B :=
  equal_from_either e (by decide) (by decide) (Or.inr (high_one e))

/-- If both inner edges were fractional, the third coefficient and the
opposite quadratic diagonal force a positive fractional pair at b-1. -/
theorem equal_two_three (e : Ends A B g 0 2 3) : Binary B := by
  apply equal_from_either e (by decide) (by decide)
  by_cases bx : Bit (B.coeff 2)
  · exact Or.inl bx
  right
  by_contra by'
  have fx := frac_of_nonbit (e.frame.hb _) (e.frame.ub _) bx
  have fy := frac_of_nonbit (e.frame.hb _) (e.frame.ub _) by'
  have a3 := no_pair_at_top e (i:=3) (by decide) (by omega) (ne_of_gt fy.1)
  have b3 : B.coeff 3=0 := by
    by_contra nz
    have := e.band 3 nz
    have := e.size
    omega
  have b1 := Green28R11.quadratic_prefix_bit e.norm a3 (Or.inl b3)
  have a1 := subtract_bit (e.frame.ha _) b1 (first_sum e.norm)
  have a2 : A.coeff 2≠0 := by
    intro az
    have sm := second_sum e.norm
    rw [az,add_zero] at sm
    exact bx (subtract_weight (e.frame.hb 2) (weight_mul (weight_bit a1) (weight_bit b1)) sm)
  have b2r := opposite_hole (swap_normalized e.norm) (by decide : 0<2) a2
  have a2r := opposite_hole e.norm (by decide : 0<2) (ne_of_gt fx.1)
  have br1 : Bit (B.reverse.coeff 1) := by
    by_contra bad
    have fr := frac_of_nonbit (e.flip.frame.hb _) (e.flip.frame.ub _) bad
    have sm := first_sum e.flip.norm
    rw [add_comm] at sm
    have ar := complementary_frac sm fr (e.flip.frame.ha _)
    have one := positive_times_frac ar.1 (e.flip.frame.ua _) fr
    exact frac_nonbit one (by simpa only [a2r,b2r,zero_add,add_zero] using second_sum e.flip.norm)
  rw [reverse_index e (j:=2) (k:=g+3) (by omega)] at b2r
  rw [reverse_index e (j:=1) (k:=g+4) (by omega)] at br1
  have f := Rows.row02_4_full e
  rw [b2r,mul_zero,add_zero] at f
  have product := positive_times_frac (lt_of_le_of_ne (e.frame.ha _) a2.symm) (e.frame.ua _) fy
  exact frac_nonbit product (subtract_bit product.1.le br1 (f ▸ e.frame.bf _))

end Green28R13
