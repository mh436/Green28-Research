import PairedRows29
import Three29

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17 Green28R21 Green28R22 Green28R27
namespace Green28R29

theorem oriented_two {A B : Poly} {p : ℕ} (S : Single A B p)
    (two : (units A).card=2) (short : 2*p≤A.natDegree) :
    (weightValues B).card+2*(units B).card+12≤(A*B).support.card := by
  have en:=S.ends
  have n2:=avoid_multiple S two 2 (by omega)
  have n3:=avoid_multiple S two 3 (by omega)
  by_cases near : 3*p<A.natDegree
  · have h:=starts S two 7 (by omega)
    have :=low_repeats S two
    omega
  have h:=starts S two 5 (by omega)
  have :=high_repeats S two (by omega) (by omega)
  omega

theorem two_units_bound {A B : Poly} {p : ℕ} (S : Single A B p)
    (two : (units A).card=2) :
    (weightValues B).card+2*(units B).card+12≤(A*B).support.card := by
  by_cases low : 2*p≤A.natDegree
  · exact oriented_two S two low
  have en:=S.ends
  have h:=oriented_two S.reflected (by rwa [unit_reverse,card_map])
    (by rw [reverse_degree_eq S.a0];omega)
  rw [Green28R18.reverse_values,unit_reverse,card_map,←reverse_mul_of_domain,
    split_card (A*B).reverse,unit_reverse,fracs_reverse,card_map,card_map,←split_card] at h
  exact h

theorem normalized_plus_sixteen {A B : Poly} {p : ℕ} (S : Single A B p) :
    (weightValues B).card+16≤(A*B).support.card := by
  have card:=S.two_units
  by_cases two : (units A).card=2
  · have :=two_units_bound S two
    have :=two_B S
    omega
  by_cases three : (units A).card=3
  · exact three_units S three
  exact four_units S (by omega)

/-- Absolute count version for the original, possibly shifted factors. -/
theorem single_plus_sixteen {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs A).card=1) :
    (weightValues B).card+16≤(A*B).support.card ∧ 26≤(weightValues B).card+16 := by
  obtain ⟨a,b,U,V,su,sv,H⟩:=split_lowest ma mb ha hb bits
  have prod : X^(a+b)*(U*V)=A*B:=by rw [←su,←sv,pow_add];ac_rfl
  have inj : Function.Injective (a+·):=fun _ _ eq=>Nat.add_left_cancel eq
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨t,ht⟩:=card_eq_one.mp one
  have S : Single U V t:=⟨H,ht⟩
  rw [←prod,card_support_shift,←sv,weightValues_shift]
  have :=Green28R26.normalized_ten S
  exact ⟨normalized_plus_sixteen S,by omega⟩

theorem single_degree_bound {A B : Poly} {p : ℕ} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (sole : fracs A={p}) :
    (weightValues B).card+16≤(A*B).support.card ∧
    max 26 (3*(minpoly ℚ (A.coeff p)).natDegree+11)≤(weightValues B).card+16 := by
  have t:=Green28R26.single_fraction_ten ma mb ha hb bits sole
  have f:=single_plus_sixteen ma mb ha hb bits (by rw [sole,card_singleton])
  exact ⟨f.1,by omega⟩

end Green28R29
