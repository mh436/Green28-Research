import Reduction31
import Mathlib.Data.Nat.Prime.Basic

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R27 Green28R29
namespace Green28R31

open Green28R28

theorem monic_singleton {P : Poly} (mon : P.Monic) (h : P.support.card=1) :
    P=X^P.natDegree := by
  obtain ⟨j,hj⟩:=card_eq_one.mp h
  have inD : P.natDegree∈P.support:=mem_support_iff.mpr (mon.coeff_natDegree ▸ one_ne_zero)
  rw [hj,mem_singleton] at inD
  ext i
  rw [coeff_X_pow]
  by_cases e : i=P.natDegree
  · rw [if_pos e,e,mon.coeff_natDegree]
  rw [if_neg e]
  by_contra ne
  have mem:=mem_support_iff.mpr ne
  rw [hj,mem_singleton] at mem
  exact e (mem.trans inD.symm)

theorem prime_of_binary {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (a : Binary A) (b : Binary B) (bits : Binary (A*B)) (prime : Nat.Prime (A*B).support.card) :
    A=X^A.natDegree ∨ B=X^B.natDegree := by
  rw [←card_product_of_bits a b bits] at prime
  rcases Nat.prime_mul_iff.mp prime with h|h
  · exact Or.inr (monic_singleton mb h.2)
  exact Or.inl (monic_singleton ma h.2)

/-- The prime counting implication has no support-size cutoff. -/
theorem prime_of_fair {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A)
    (hb : Nonneg B) (bits : Binary (A*B)) (fair : Fair (A*B))
    (prime : Nat.Prime (A*B).support.card) :
    A=X^A.natDegree ∨ B=X^B.natDegree := by
  obtain ⟨a,b⟩:=fair A B ma mb ha hb rfl
  exact prime_of_binary ma mb a b bits prime

theorem nineteen_or_twenty_three {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (size : (A*B).support.card=19 ∨ (A*B).support.card=23)
    (cover : CoverAt (A*B).support.card) :
    A=X^A.natDegree ∨ B=X^B.natDegree := by
  apply prime_of_fair ma mb ha hb bits (fair_of_cover_at _ bits (by omega) cover)
  rcases size with h|h <;> rw [h] <;> decide

theorem unique_sums_through_23 (cover : Cover) {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (hi : (A*B).support.card≤23)
    {i j k l : ℕ} (ai : i∈A.support) (bj : j∈B.support) (ak : k∈A.support)
    (bl : l∈B.support) (eq : i+j=k+l) : i=k ∧ j=l := by
  obtain ⟨a,b⟩:=fair_through_23 cover _ bits hi A B ma mb ha hb rfl
  exact unique_of_bits ha hb bits a b ai bj ak bl eq

end Green28R31
