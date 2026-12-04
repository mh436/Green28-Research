import Final
import Raw01x01
import Raw02x03

open Polynomial

-- The two independent certificate paths use definitionally the same numeric CNF.
example : Green28R06.Raw01x01.formula = Green28R06.numeric Green28R06.Pair01x01.data := by rfl
example : Green28R06.Raw02x03.formula = Green28R06.numeric Green28R06.Pair02x03.data := by rfl

#check Green28R06.fair_through_twenty_one
#print Green28R02.FairThrough
#print Green28.Fair
#print Green28.Binary
#print Green28.Nonneg

-- Check the finite result with every quantifier and the coefficient domain exposed.
#check (Green28R06.fair_through_twenty_one :
  ∀ F : Polynomial ℝ, (∀ i, F.coeff i=0 ∨ F.coeff i=1) → F.natDegree≤21 →
    ∀ A B : Polynomial ℝ, A.Monic → B.Monic →
      (∀ i, 0≤A.coeff i) → (∀ j, 0≤B.coeff j) → A*B=F →
      (∀ i, A.coeff i=0 ∨ A.coeff i=1) ∧ (∀ j, B.coeff j=0 ∨ B.coeff j=1))
#check Green28R06.third_two_blocks_k

-- A 7-by-13 decomposition need not initially have unit constant terms.
example (A B : Green28.Poly) (ma : A.Monic) (mb : B.Monic)
    (ha : Green28.Nonneg A) (hb : Green28.Nonneg B) (bits : Green28.Binary (A*B))
    (da : A.natDegree=7) (db : B.natDegree=13) : Green28.Binary A ∧ Green28.Binary B :=
  Green28R06.fair_through_twenty_one _ bits (by rw [ma.natDegree_mul mb, da, db]; decide)
    A B ma mb ha hb rfl

#print axioms Green28R06.fair_through_twenty_one
#print axioms Green28R06.third_two_blocks_k
