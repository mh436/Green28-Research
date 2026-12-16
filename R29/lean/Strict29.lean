import Support29

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R21 Green28R22 Green28R27
namespace Green28R29

def strictPositions (P : Poly) : Finset ℕ :=
  P.support.filter (fun i => 0<P.coeff i ∧ P.coeff i<1)

def strictValues (P : Poly) : Finset ℝ := (strictPositions P).image P.coeff

theorem strict_eq {A B : Poly} (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) : strictPositions A=fracs A := by
  ext i
  rw [strictPositions,mem_filter,mem_fracs,mem_support_iff]
  exact ⟨fun h=>⟨h.1,h.2.2.ne⟩,fun h=>⟨h.1,lt_of_le_of_ne (ha i) h.1.symm,
    lt_of_le_of_ne (coeff_bound A B mb ha hb bits i) h.2⟩⟩

/-- One strict position on the left. Distinct strict values are counted on the right. -/
theorem strict_support_bound {A B : Poly} {p : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : strictPositions A={p}) :
    (strictValues B).card+16≤(A*B).support.card ∧
    max 26 (3*(minpoly ℚ (A.coeff p)).natDegree+11)≤(strictValues B).card+16 := by
  rw [strict_eq mb ha hb bits] at sole
  rw [strictValues,strict_eq ma hb ha (by rwa [mul_comm])]
  exact single_degree_bound ma mb ha hb bits sole

theorem strict_support_bound_right {A B : Poly} {p : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : strictPositions B={p}) :
    (strictValues A).card+16≤(A*B).support.card ∧
    max 26 (3*(minpoly ℚ (B.coeff p)).natDegree+11)≤(strictValues A).card+16 := by
  rw [mul_comm]
  exact strict_support_bound mb ma hb ha (by rwa [mul_comm]) sole

theorem no_single_through_25 {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (size : (A*B).support.card≤25) :
    (strictPositions A).card≠1 ∧ (strictPositions B).card≠1 := by
  rw [strict_eq mb ha hb bits,strict_eq ma hb ha (by rwa [mul_comm])]
  constructor
  · intro one;have := single_plus_sixteen ma mb ha hb bits one;omega
  · intro one;have h:= single_plus_sixteen mb ma hb ha (by rwa [mul_comm]) one
    rw [mul_comm B A] at h;omega

end Green28R29
