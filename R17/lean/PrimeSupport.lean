import FractionRows

noncomputable section
open Finset Polynomial Green28
namespace Green28R17

private theorem one_power {P : Poly} (bits : Binary P) (size : P.support.card=1) : ∃ t,P=X^t := by
  obtain ⟨t,eq⟩:=card_eq_one.mp size
  refine ⟨t,?_⟩
  ext i
  by_cases it : i=t
  · subst i
    have pos : t∈P.support := by rw [eq];simp
    simp [coeff_X_pow,(bits t).resolve_left (mem_support_iff.mp pos)]
  · have z : P.coeff i=0 := by
      by_contra h
      have hit:=mem_support_iff.mpr h;rw [eq,mem_singleton] at hit;exact it hit
    simp [coeff_X_pow,it,Ne.symm it,z]

/-- Evaluation at one turns a prime support count into a monomial-factor criterion. -/
theorem prime_fair_product {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (fair : Fair (A*B)) (prime : ∀ m n : Nat, m*n=(A*B).support.card → m=1 ∨ n=1) :
    (∃ a,A=X^a) ∨ (∃ b,B=X^b) := by
  obtain ⟨ba,bb⟩:=fair A B ma mb ha hb rfl
  have mass:=binary_mass bits
  rw [Polynomial.eval_mul,←binary_mass ba,←binary_mass bb] at mass
  have eq : (A*B).support.card=A.support.card*B.support.card := by exact_mod_cast mass
  rcases prime _ _ eq.symm with a|b
  · exact Or.inl (one_power ba a)
  · exact Or.inr (one_power bb b)

theorem factors_of_seventeen (m n : Nat) (eq : m*n=17) : m=1 ∨ n=1 := by
  have mm : m≤17 := Nat.le_of_dvd (by decide) ⟨n,eq.symm⟩
  have nn : n≤17 := Nat.le_of_dvd (by decide) ⟨m,by rw [Nat.mul_comm n m];exact eq.symm⟩
  have finite : ∀ a b : Fin 18, a.val*b.val=17 → a.val=1 ∨ b.val=1 := by decide
  exact finite ⟨m,by omega⟩ ⟨n,by omega⟩ eq
end Green28R17
