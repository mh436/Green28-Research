import Bridge37

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17
open Green28R27 Green28R28 Green28R29 Green28R31
namespace Green28R37

def Pairs (r c s : ℕ) : Prop :=
  (s=24 ∧ ((r=1 ∧ c=24) ∨ (r=2 ∧ c=12) ∨ (r=3 ∧ c=8) ∨ (r=4 ∧ c=6))) ∨
  (s=25 ∧ ((r=1 ∧ c=25) ∨ (r=5 ∧ c=5)))

theorem factors_of_size {r c s : ℕ} (rangeS : 24≤s ∧ s≤25)
    (prod : r*c=s) (ord : r≤c) : Pairs r c s := by
  have ge : 1≤r := by
    by_contra! bad
    rw [show r=0 by omega,zero_mul] at prod
    omega
  have le : r≤5 := by
    by_contra! bad
    have b := Nat.mul_le_mul (show 6≤r by omega) (show 6≤c by omega)
    omega
  unfold Pairs
  rcases (show r=1 ∨ r=2 ∨ r=3 ∨ r=4 ∨ r=5 by omega) with h|h|h|h|h <;> subst r <;> omega

theorem classify {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (lo : 24≤(A*B).support.card) (hi : (A*B).support.card≤25)
    (geo : Covers (A*B).support.card) :
    Pairs (min A.support.card B.support.card) (max A.support.card B.support.card)
      (A*B).support.card ∧
    (∀ i∈A.support, ∀ j∈B.support, cells A.support B.support (i+j)={(i,j)}) := by
  obtain ⟨a,b⟩ := fair_at _ bits lo hi geo A B ma mb ha hb rfl
  have mul := card_product_of_bits a b bits
  constructor
  · apply factors_of_size ⟨lo,hi⟩ _ (min_le_max)
    rcases le_total A.support.card B.support.card with h|h
    · rwa [min_eq_left h,max_eq_right h]
    rwa [min_eq_right h,max_eq_left h,Nat.mul_comm]
  intro i hi j hj
  ext ⟨k,l⟩
  rw [mem_singleton,mem_cells]
  constructor
  · rintro ⟨⟨hk,hl⟩,eq⟩
    obtain ⟨rfl,rfl⟩ := unique_of_bits ha hb bits a b hk hl hi hj eq
    rfl
  intro h
  obtain ⟨rfl,rfl⟩ := Prod.mk.inj h
  exact ⟨⟨hi,hj⟩,rfl⟩

end Green28R37
