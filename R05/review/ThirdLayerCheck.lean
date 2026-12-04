import EndApplications

noncomputable section
open Polynomial Green28 Green28R03 Green28R04

/- Independent check for the R04 review. All declarations are outside the
   project's namespaces. The quantities p, q and qr are those of BandFrame
   and its forward and reflected BandGeometry. -/
namespace Green28Review

/-- The local factor of a complete unit-constant product may have degree three. -/
theorem cubic_factor (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (a0 : A.coeff 0 = 1) (b0 : B.coeff 0 = 1) (degree : B.natDegree ≤ 3) :
    Binary B := by
  by_cases small : B.natDegree ≤ 2
  · exact small_factor_binary_any B A mb ma hb ha (by rwa [mul_comm]) small
  by_cases absent : B.coeff 1 = 0
  · apply thin_ends_binary A B ma mb ha hb bits a0 b0 0 1 (by decide)
    intro j nz
    have ne : j ≠ 1 := fun eq => nz (eq ▸ absent)
    omega
  by_cases missing : B.coeff 2 = 0
  · apply thin_ends_binary A B ma mb ha hb bits a0 b0 1 0 (by decide)
    intro j nz
    have ne : j ≠ 2 := fun eq => nz (eq ▸ missing)
    omega
  obtain binary | exceptional | reflected :=
    thin_two_dichotomy A B ma mb ha hb bits a0 b0 1 1 (by decide) (fun j _ => by omega)
  · exact binary
  · exact False.elim (absent exceptional.1)
  · have eq : B.reverse.coeff 1 = B.coeff 2 := by
      rw [coeff_reverse, revAt_le (by omega : 1 ≤ B.natDegree), show B.natDegree-1 = 2 by omega]
    exact False.elim (missing (eq ▸ reflected.1))

private theorem narrow_prefix {A B : Poly} {g p s q : ℕ}
    (c : BandFrame A B g 3 p) (f : BandGeometry A B g 3 p s q)
    (pg : p < g) (qg : q < g) (front : Fair (cut (A*B) (· ≤ g+3))) :
    Binary (cut B (· ≤ q)) := by
  have budget := f.budget
  have pure (m : ℕ) (hi : p+q ≤ m) (left : m < g+p) (right : m < g+q) :
      cut (A*B) (· ≤ m) = cut A (· ≤ p) * cut B (· ≤ q) := by
    apply cut_mul
    intro i j ai bj
    have al := f.aBand i ai
    have bl := f.bBand j bj
    omega
  by_cases wide : 3 < p ∧ 3 < q
  · have eq := pure (g+3) budget (by omega) (by omega)
    have bits := eq ▸ cut_bin (A*B) (· ≤ g+3) c.bf
    have mon := monic_prefix_factors A B p q c.ha c.hb c.a0 c.b0 c.ua c.ub bits
    exact (front _ _ mon.1 mon.2 (cut_nn _ _ c.ha) (cut_nn _ _ c.hb) eq.symm).2
  · have eq := pure (p+q) le_rfl (by omega) (by omega)
    have bits := eq ▸ cut_bin (A*B) (· ≤ p+q) c.bf
    have mon := monic_prefix_factors A B p q c.ha c.hb c.a0 c.b0 c.ua c.ub bits
    have a0 : (cut A (· ≤ p)).coeff 0 = 1 := by simp [c.a0]
    have b0 : (cut B (· ≤ q)).coeff 0 = 1 := by simp [c.b0]
    by_cases sq : q ≤ 3
    · exact cubic_factor _ _ mon.1 mon.2 (cut_nn _ _ c.ha) (cut_nn _ _ c.hb)
        bits a0 b0 ((prefix_deg B q).trans sq)
    · have swap : Binary (cut B (· ≤ q) * cut A (· ≤ p)) := by rwa [mul_comm]
      have left := cubic_factor _ _ mon.2 mon.1 (cut_nn _ _ c.hb) (cut_nn _ _ c.ha)
        swap b0 a0 ((prefix_deg A p).trans (by omega))
      exact binary_cofactor _ _ mon.1 left (cut_nn _ _ c.hb) (cut_nn _ _ c.ha) swap

/-- At h = 3 the two narrow ends suffice when every occupied short-factor
    index belongs to one of them. No sparse or finite-degree input is used. -/
theorem narrow_ends {A B : Poly} {g p s q sr qr : ℕ}
    (c : BandFrame A B g 3 p) (f : BandGeometry A B g 3 p s q)
    (r : BandGeometry A.reverse B.reverse g 3 p sr qr)
    (pg : p < g) (qg : q < g) (rg : qr < g)
    (ends : ∀ j, B.coeff j ≠ 0 → j ≤ q ∨ B.natDegree-j ≤ qr)
    (front : Fair (cut (A*B) (· ≤ g+3))) (back : Fair (down (A*B) (4*g+3))) :
    Binary A ∧ Binary B := by
  have low := narrow_prefix c f pg qg front
  have high := narrow_prefix c.reflected r pg rg (c.reflected_prefix_fair back)
  have binary : Binary B := by
    intro j
    by_cases zero : B.coeff j = 0
    · exact Or.inl zero
    rcases ends j zero with lo | hi
    · simpa only [coeff_cut, if_pos lo] using low j
    · have bound := le_natDegree_of_ne_zero zero
      have eq : B.reverse.coeff (B.natDegree-j) = B.coeff j := by
        rw [coeff_reverse, revAt_le (by omega), show B.natDegree-(B.natDegree-j) = j by omega]
      simpa only [coeff_cut, if_pos hi, eq] using high (B.natDegree-j)
  exact ⟨binary_cofactor A B c.mb binary c.ha c.hb c.bf, binary⟩

/-- A degree deficit p at least g+2 leaves total short-factor end width at most one. -/
theorem large_deficit {A B : Poly} {g p s q : ℕ}
    (c : BandFrame A B g 3 p) (f : BandGeometry A B g 3 p s q) (large : g+2 ≤ p) :
    Binary A ∧ Binary B := by
  have db := c.db
  have budget := f.budget
  have binary : Binary B := by
    apply thin_ends_binary A B c.ma c.mb c.ha c.hb c.bf c.a0 c.b0 q (B.natDegree-(g+q)) (by omega)
    intro j nz
    have band := f.bBand j nz
    omega
  exact ⟨binary_cofactor A B c.mb binary c.ha c.hb c.bf, binary⟩

#print axioms cubic_factor
#print axioms narrow_ends
#print axioms large_deficit

end Green28Review
