import SingleSix
import ThreeWeights

noncomputable section
open Finset Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R16
namespace Green28R17

theorem weightValues_shift (P : Poly) (a : Nat) : weightValues (X^a*P)=weightValues P := by
  classical
  have value (i : Nat) : (X^a*P).coeff (a+i)=P.coeff i := by
    rw [coeff_X_pow_mul',if_pos (by omega),show a+i-a=i by omega]
  ext x
  change x∈(fracs (X^a*P)).image _ ↔ x∈(fracs P).image _
  rw [fracs_shift,mem_image,mem_image]
  constructor
  · rintro ⟨j,hj,e⟩;obtain ⟨i,hi,rfl⟩:=mem_image.mp hj
    exact ⟨i,hi,(value i).symm.trans e⟩
  · rintro ⟨i,hi,e⟩
    exact ⟨a+i,mem_image.mpr ⟨i,hi,rfl⟩,(value i).trans e⟩

/-- Unrestricted positions and degrees; all factors are monic and nonnegative over the reals. -/
theorem single_fraction_obstructions {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs A).card=1) :
    6≤(fracs B).card ∧ 3≤(weightValues B).card ∧
      (A*B).support.card<2*(units A).card*(fracs B).card := by
  refine ⟨single_fraction_six ma mb ha hb bits one,?_,(single_fraction_constraints ma mb ha hb bits one).2.2⟩
  obtain ⟨a,b,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have inj : Function.Injective (a+·) := fun _ _ eq=>Nat.add_left_cancel eq
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨t,ht⟩:=card_eq_one.mp one
  have S : Single U V t := ⟨N,ht⟩
  rw [←sv,weightValues_shift]
  exact S.at_least_three_values

end Green28R17
