import Repeat27

open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17
namespace Green28R27

/-- The two extra copies, distributed between the two factors, are in addition to
    two unit ends on either side and the unique fraction on the first side. -/
theorem normalized_single_bound {A B : Poly} {t : ℕ} (S : Single A B t) :
    (weightValues B).card+9≤(A*B).support.card := by
  have ht:=S.first_weight.1
  have nb:=mem_fracs.mp ht
  have notA : ¬Binary A:=fun h=>(h t).elim S.fraction.1 S.fraction.2
  have notB : ¬Binary B:=fun h=>(h t).elim nb.1 nb.2
  have rank:=(gridOf A B S.toNormalized notA notB).three_extra
  have bt:=le_natDegree_of_ne_zero nb.1
  have end0:=S.ends.1
  have right : 2≤(units B).card:=one_lt_card.mpr
    ⟨0,mem_units.mpr S.b0,B.natDegree,mem_units.mpr S.mb.coeff_natDegree,by omega⟩
  rw [split_card A,split_card B,S.sole,card_singleton] at rank
  have left:=S.two_units
  have extra:=extra_position S
  by_cases two : (units A).card=2
  · have :=trinomial_repeats S two
    omega
  omega

/-- One fractional position forces at least nineteen terms. Lowest exponents need not vanish. -/
theorem single_support_bound {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A)
    (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs A).card=1) :
    max 19 ((weightValues B).card+9)≤(A*B).support.card := by
  obtain ⟨a,b,U,V,su,sv,H⟩:=split_lowest ma mb ha hb bits
  have prod : X^(a+b)*(U*V)=A*B := by rw [←su,←sv,pow_add];ac_rfl
  have inj : Function.Injective (a+·) := fun _ _ eq=>Nat.add_left_cancel eq
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨t,ht⟩:=card_eq_one.mp one
  have S : Single U V t:=⟨H,ht⟩
  rw [←prod,card_support_shift,←sv,weightValues_shift]
  have :=Green28R26.normalized_ten S
  have :=normalized_single_bound S
  omega

theorem multi_fraction {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B))
    (size : (A*B).support.card≤18) (bad : ¬Binary A) :
    2≤(fracs A).card := by
  have pos : 0<(fracs A).card:=by
    apply card_pos.mpr
    by_contra empty
    apply bad
    intro i
    by_contra! h
    exact empty ⟨i,mem_fracs.mpr h⟩
  by_contra! small
  have := single_support_bound ma mb ha hb bits (by omega)
  omega

end Green28R27
