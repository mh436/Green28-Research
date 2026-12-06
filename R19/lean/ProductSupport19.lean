import Sides19
import NormMass19

noncomputable section
open Finset Polynomial Green28 Green28R03 Green28R17 Green28R18
namespace Green28R19

theorem normalized_support {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3) :
    (units A).card*((units A).card+2)≤2*((A*B).support.card+1) ∧ 46≤(A*B).support.card := by
  obtain ⟨w,alpha,wt,all⟩:=alphabet_of_three P three
  obtain ⟨f,hf⟩:=actual_families P three alpha wt all
  obtain ⟨l,r⟩:=normalized_sides P three alpha wt all hf
  have total:=unit_sides_sum (show t∉units A from fun h=>P.fraction.2 (mem_units.mp h))
  obtain ⟨C⟩:=actual_mass P three alpha wt all
  have both:=support_estimates C alpha f hf (by omega)
  exact_mod_cast both

theorem three_value_support {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (one : (fracs A).card=1) (three : (weightValues B).card=3) :
    (units A).card*((units A).card+2)≤2*((A*B).support.card+1) ∧ 46≤(A*B).support.card := by
  obtain ⟨a,b,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have inj : Function.Injective (a+·):=fun _ _ e=>Nat.add_left_cancel e
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨t,sole⟩:=card_eq_one.mp one
  rw [←sv,weightValues_shift] at three
  have prod : X^(a+b)*(U*V)=A*B := by rw [←su,←sv,pow_add];ac_rfl
  rw [←prod,Green28R16.card_support_shift,←su,units_shift,card_image_of_injective _ inj]
  exact normalized_support (show Single U V t from ⟨N,sole⟩) three

theorem four_values_through_45 {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (one : (fracs A).card=1) (small : (A*B).support.card≤45) :
    4≤(weightValues B).card := by
  have ge:=(single_fraction_obstructions ma mb ha hb bits one).2.1
  by_contra! few
  have big:=(three_value_support ma mb ha hb bits one (by omega)).2
  omega

theorem four_values_right_through_45 {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (one : (fracs B).card=1) (small : (A*B).support.card≤45) :
    4≤(weightValues A).card :=
  four_values_through_45 mb ma hb ha (by rwa [mul_comm]) one (by rwa [mul_comm])
end Green28R19
