import ProofReverse

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R04

/-- An isolated binary product with unit constant term and a monic factor of degree
at most two forces that factor to be binary, for arbitrary opposite degree. -/
theorem small_factor_binary (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B)) (u : (A*B).coeff 0 = 1)
    (small : A.natDegree ≤ 2) : Binary A := by
  rw [mul_coeff_zero] at u
  obtain ⟨a0,b0⟩ := one_pair (ha 0) (hb 0) (coeff_bound A B mb ha hb bf 0)
    (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) 0) u
  intro i
  by_cases iz : i=0
  · exact Or.inr (iz ▸ a0)
  by_cases top : i=A.natDegree
  · exact Or.inr (top ▸ ma.coeff_natDegree)
  by_cases inactive : A.coeff i=0
  · exact Or.inl inactive
  have deg := le_natDegree_of_ne_zero inactive
  have two : A.natDegree=2 := by omega
  have index : i=1 := by omega
  subst i
  have a2 : A.coeff 2=1 := two ▸ ma.coeff_natDegree
  have b1 : B.coeff 1=0 := by
    by_contra bn
    have clash := unit_pair_unique A B ha hb bf 2 0 1 1 a2 b0 inactive bn (by decide)
    omega
  have single := coeff_single_pair A B 1 0 (by
    intro x y xy _ by'
    have ny : y≠1 := fun e => by' (e ▸ b1)
    omega)
  simpa only [single, b0, mul_one] using bf (1+0)

/-- Monic integer division determines the cofactor once the short factor is known. -/
theorem both_of_small_factor (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B)) (u : (A*B).coeff 0 = 1)
    (small : A.natDegree ≤ 2) : Binary A ∧ Binary B := by
  have ba := small_factor_binary A B ma mb ha hb bf u small
  exact ⟨ba,binary_cofactor B A ma ba hb ha (by rwa [mul_comm B A])⟩

/-- The same short-factor test works with leading zero positions in the coefficient
list of the product, by reflecting both factors about their own degrees. -/
theorem small_factor_binary_any (A B : Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B))
    (small : A.natDegree ≤ 2) : Binary A := by
  have nz := (ma.mul mb).ne_zero
  have trailing := (bf (A*B).natTrailingDegree).resolve_left (coeff_natTrailingDegree_ne_zero.mpr nz)
  change (A*B).trailingCoeff=1 at trailing
  rw [trailingCoeff_mul] at trailing
  have ab := one_pair (ha A.natTrailingDegree) (hb B.natTrailingDegree)
    (coeff_bound A B mb ha hb bf _) (coeff_bound B A ma hb ha (by rwa [mul_comm B A]) _) trailing
  have flipped : Binary (A.reverse*B.reverse) := by
    rw [← reverse_mul_of_domain]
    exact (bit_reflect _ _).2 bf
  apply (bit_reflect A A.natDegree).1
  apply small_factor_binary A.reverse B.reverse ((reverse_leadingCoeff (f:=A)).trans ab.1)
    ((reverse_leadingCoeff (f:=B)).trans ab.2)
    (fun n => (coeff_reverse A n).symm ▸ ha _) (fun n => (coeff_reverse B n).symm ▸ hb _) flipped
  · simp only [mul_coeff_zero, coeff_zero_reverse, ma.leadingCoeff, mb.leadingCoeff, one_mul]
  · exact A.reverse_natDegree_le.trans small

end Green28R04
