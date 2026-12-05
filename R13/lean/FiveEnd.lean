import EqualEdge

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R08

namespace Green28R13
variable {A B : Poly} {g : Nat}

/-- The width-five band is read from its inner edge after reflection.
No general theorem about quintic factors is required. -/
theorem equal_zero_five (e : Ends A B g 0 0 5) : Binary B := by
  have far : Bit (B.reverse.coeff (g+5)) := by
    rw [reverse_index e (k:=0) (by omega)]
    exact Or.inr e.frame.b0
  have h0 := rect_edge e.flip (equal_rectangle e.flip far)
  rw [reverse_index e (j:=5) (k:=g) (by omega)] at h0
  have early (i : Nat) (hi : i≤4) : Bit (B.coeff i) := by
    by_cases iz : i=0
    · exact Or.inr (iz ▸ e.frame.b0)
    · apply Or.inl
      by_contra nz
      have := e.band i nz
      have := e.size
      omega
  have c := swap_normalized e.norm
  have wa (i : Nat) (hi : i≤4) : Weight (A.coeff i) :=
    weight_bit (Green28R09.binary_prefix_cofactor c.ha c.hb c.bits c.a0 early i hi)
  have h1 : Bit (B.coeff (g+1)) := by
    have eq := Rows.row00_1_full e
    rw [add_comm _ (B.coeff (g+1))] at eq
    exact subtract_weight (e.frame.hb _) (weight_mul (wa 1 (by decide)) (weight_bit h0)) (eq ▸ e.frame.bf _)
  have h2 : Bit (B.coeff (g+2)) := by
    have eq := Rows.row00_2_full e
    rw [add_comm _ (B.coeff (g+2))] at eq
    exact subtract_weight (e.frame.hb _) (weight_add (weight_mul (wa 2 (by decide)) (weight_bit h0)) (weight_mul (wa 1 (by decide)) (weight_bit h1))) (eq ▸ e.frame.bf _)
  have h3 : Bit (B.coeff (g+3)) := by
    have eq := Rows.row00_3_full e
    rw [add_comm _ (B.coeff (g+3))] at eq
    exact subtract_weight (e.frame.hb _) (weight_add (weight_add (weight_mul (wa 3 (by decide)) (weight_bit h0)) (weight_mul (wa 2 (by decide)) (weight_bit h1))) (weight_mul (wa 1 (by decide)) (weight_bit h2))) (eq ▸ e.frame.bf _)
  have h4 : Bit (B.coeff (g+4)) := by
    have eq := Rows.row00_4_full e
    rw [add_comm _ (B.coeff (g+4))] at eq
    exact subtract_weight (e.frame.hb _) (weight_add (weight_add (weight_add (weight_mul (wa 4 (by decide)) (weight_bit h0)) (weight_mul (wa 3 (by decide)) (weight_bit h1))) (weight_mul (wa 2 (by decide)) (weight_bit h2))) (weight_mul (wa 1 (by decide)) (weight_bit h3))) (eq ▸ e.frame.bf _)
  intro j
  by_cases zero : B.coeff j=0
  · exact Or.inl zero
  have loc := e.band j zero
  have d := e.degree
  have bound := le_natDegree_of_ne_zero zero
  rcases (show j=0 ∨ j=g ∨ j=g+1 ∨ j=g+2 ∨ j=g+3 ∨ j=g+4 ∨ j=g+5 by omega) with
    rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact Or.inr e.frame.b0
  · exact h0
  · exact h1
  · exact h2
  · exact h3
  · exact h4
  · exact Or.inr e.top

end Green28R13
