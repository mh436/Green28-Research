import Contacts27

open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17
namespace Green28R27

/-- At least one sum beyond the saturated unit pairs and the fractional row.
    With two units the opposite end contributes a different extra sum. -/
theorem extra_contacts {A B : Poly} {t : Nat} (S : Single A B t) :
    (units A).card*(units B).card+B.support.card+
      (if (units A).card=2 then 2 else 1)≤(A*B).support.card := by
  obtain ⟨sub,size⟩:=counted_size S
  have en:=S.ends
  obtain ⟨mem,off⟩:=extra_unit_entry S (mem_units.mpr S.ma.coeff_natDegree) (by omega)
  have added:=insert_subset mem sub
  rw [←size]
  split_ifs with two
  · have ends : units A={0,A.natDegree} := by
      symm
      apply eq_of_subset_of_card_le
      · intro i hi
        rcases mem_insert.mp hi with h|h
        · exact h ▸ mem_units.mpr S.a0
        exact (mem_singleton.mp h) ▸ mem_units.mpr S.ma.coeff_natDegree
      rw [two,card_insert_of_not_mem (by simp;omega),card_singleton]
    obtain ⟨_,copy,small⟩:=two_positions S (by
      intro i hi ne
      rw [ends,mem_insert,mem_singleton] at hi
      omega)
    obtain ⟨z,hz,out,last⟩:=opposite_entry S
    have ne : z≠A.natDegree+t:=by intro e;rw [e,copy] at last;linarith
    have fresh : z∉insert (A.natDegree+t) (counted A B t):=fun h=>(mem_insert.mp h).elim ne out
    have count:=card_le_card (insert_subset hz added)
    rw [card_insert_of_not_mem fresh,card_insert_of_not_mem off] at count
    exact count
  have count:=card_le_card added
  rwa [card_insert_of_not_mem off] at count

theorem normalized_twenty {A B : Poly} {t : Nat} (S : Single A B t) :
    max 20 ((weightValues B).card+10)≤(A*B).support.card := by
  have ten:=Green28R26.normalized_ten S
  have occ:=le_natDegree_of_ne_zero (mem_fracs.mp S.first_weight.1).1
  have positive:=S.ends.1
  have mb : 2≤(units B).card:=one_lt_card.mpr
    ⟨0,mem_units.mpr S.b0,B.natDegree,mem_units.mpr S.mb.coeff_natDegree,by omega⟩
  have budget:=extra_contacts S
  rw [split_card B] at budget
  have both:=S.two_units
  have lower:=Nat.mul_le_mul_left (units A).card mb
  split_ifs at budget with h
  · have :=trinomial_repeats S h
    omega
  have :=extra_position S
  omega

/-- Arbitrary lowest powers and nonnegative real coefficients. -/
theorem single_at_least_twenty {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs A).card=1) :
    max 20 ((weightValues B).card+10)≤(A*B).support.card := by
  obtain ⟨a,b,U,V,su,sv,H⟩:=split_lowest ma mb ha hb bits
  have prod : X^(a+b)*(U*V)=A*B:=by rw [←su,←sv,pow_add];ac_rfl
  have inj : Function.Injective (a+·):=fun _ _ eq=>Nat.add_left_cancel eq
  rw [←su,fracs_shift,card_image_of_injective _ inj] at one
  obtain ⟨t,ht⟩:=card_eq_one.mp one
  rw [←prod,card_support_shift,←sv,weightValues_shift]
  exact normalized_twenty (t:=t) ⟨H,ht⟩

end Green28R27
