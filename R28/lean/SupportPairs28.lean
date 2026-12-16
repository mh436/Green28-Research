import Reduce18

open Polynomial Green28 Green28R03 Green28R17

namespace Green28R28

/-- The three possible ordered pairs of numbers of nonzero terms. -/
def Sizes18 (r c : ℕ) : Prop :=
  (r=1 ∧ c=18) ∨ (r=2 ∧ c=9) ∨ (r=3 ∧ c=6)

theorem sizes_of_product {r c : ℕ} (ord : r≤c) (h : r*c=18) : Sizes18 r c := by
  have small : r<5 := by
    by_contra! large
    have bound := Nat.mul_le_mul large (le_trans large ord)
    omega
  unfold Sizes18
  rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 ∨ r=4 by omega) with hr|hr|hr|hr|hr <;>
    subst r <;> omega

theorem card_product_of_bits {A B : Poly} (a : Binary A) (b : Binary B)
    (bits : Binary (A*B)) :
    A.support.card * B.support.card = (A*B).support.card := by
  have h : (A.support.card:ℝ) * (B.support.card:ℝ) = ((A*B).support.card:ℝ) := by
    rw [binary_mass a,binary_mass b,binary_mass bits,eval_mul]
  exact_mod_cast h

theorem unique_of_bits {A B : Poly} (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (a : Binary A) (b : Binary B)
    {i j k l : ℕ} (hi : i∈A.support) (hj : j∈B.support)
    (hk : k∈A.support) (hl : l∈B.support) (eq : i+j=k+l) : i=k ∧ j=l := by
  have x := (a k).resolve_left (mem_support_iff.mp hk)
  have y := (b l).resolve_left (mem_support_iff.mp hl)
  have e := unit_pair_unique A B ha hb bits k l i j x y (mem_support_iff.mp hi)
    (mem_support_iff.mp hj) eq
  exact ⟨e, by omega⟩

end Green28R28
