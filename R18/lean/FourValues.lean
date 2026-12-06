import ActualWord
import Family0
import Family1
import Family2
import Family3
import Family4
import Contact0
import Contact1
import Contact2
import Contact3
import Contact4
import Contact5
import Contact6
import Contact7
import Contact8

noncomputable section
open Polynomial Finset Green28 Green28R17
namespace Green28R18

theorem classify_rows {u w} (alpha : Alphabet u w) (rows : Rows u w) (W : FourWord u w)
    (wh : w≠1-u*(1-u)) : Candidate u w := by
  rcases word_shape alpha W wh with sh|sh|sh|sh|sh
  · exact Family0.classify alpha rows wh sh
  · exact Family1.classify alpha rows wh sh
  · exact Family2.classify alpha rows wh sh
  · exact Family3.classify alpha rows wh sh
  · exact Family4.classify alpha rows wh sh

theorem exclude_contacts {u w} (alpha : Alphabet u w) (W : FourWord u w) : ¬Candidate u w := by
  rintro ⟨p,hp,R⟩
  simp only [finalParams,List.mem_cons,List.not_mem_nil,or_false] at hp
  rcases hp with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact Core0.exclude alpha R W
  · exact Core1.exclude alpha R W
  · exact Core2.exclude alpha R W
  · exact Core3.exclude alpha R W
  · exact Core4.exclude alpha R W
  · exact Core5.exclude alpha R W
  · exact Core6.exclude alpha R W
  · exact Core7.exclude alpha R W
  · exact Core8.exclude alpha R W

theorem normalized_five_units {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3) :
    5≤(units A).card := by
  by_contra! few
  have cap : (units A).card≤4 := by omega
  obtain ⟨a,b,ap,at',tb,bd,layout⟩:=four_unit_layout P three cap
  obtain ⟨w,alpha,wt,all⟩:=alphabet_of_three P three
  obtain ⟨W⟩:=word_from_product P ap at' tb bd layout alpha all
  obtain ⟨i,fi,ei⟩:=P.compensating
  have row (s : Letter) (hs : s.value (A.coeff t) w∈weightValues B) : HasRow (A.coeff t) w s := by
    obtain ⟨i,j,k,lim,eq⟩:=true_row_counts P hs all
    exact ⟨⟨i,j,k⟩,short_counts_mem _ _ _ (le_trans lim cap),eq⟩
  have rows : Rows (A.coeff t) w :=
    ⟨row .u (mem_image.mpr ⟨i,fi,ei⟩),row .v (mem_image.mpr ⟨t,P.first_weight.1,P.first_weight.2.1⟩),
      row .w wt⟩
  have wh : w≠1-A.coeff t*(1-A.coeff t) := fun eq=>no_endpoint_mass P three (eq ▸ wt)
  exact exclude_contacts alpha W (classify_rows alpha rows W wh)

theorem four_values_of_small_unit_count {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (binary : Binary (A*B))
    (single : (fracs A).card=1) (units_le : (units A).card≤4) : 4≤(weightValues B).card := by
  obtain ⟨a,b,U,V,sa,sb,N⟩:=split_lowest ma mb ha hb binary
  have inj : Function.Injective (a+·) := fun _ _ eq=>Nat.add_left_cancel eq
  rw [←sa,fracs_shift,card_image_of_injective _ inj] at single
  rw [←sa,units_shift,card_image_of_injective _ inj] at units_le
  rw [←sb,weightValues_shift]
  obtain ⟨t,sole⟩:=card_eq_one.mp single
  let P : Single U V t:=⟨N,sole⟩
  have lower:=P.at_least_three_values
  by_contra! few
  have more:=normalized_five_units P (by omega)
  omega

theorem five_units_of_three_values {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (binary : Binary (A*B))
    (single : (fracs A).card=1) (three : (weightValues B).card=3) : 5≤(units A).card := by
  by_contra! h
  have e:=four_values_of_small_unit_count ma mb ha hb binary single (by omega)
  omega

theorem four_values_when_right_sparse {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (binary : Binary (A*B))
    (single : (fracs B).card=1) (units_le : (units B).card≤4) : 4≤(weightValues A).card :=
  four_values_of_small_unit_count mb ma hb ha (by rwa [mul_comm]) single units_le

end Green28R18
