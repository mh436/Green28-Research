import ResidualMass

noncomputable section
open Finset Polynomial Green28 Green28R03 Green28R04 Green28R17
namespace Green28R18

theorem reverse_values (P : Poly) : weightValues P.reverse=weightValues P := by
  ext w
  simp only [weightValues,mem_image,fracs_reverse,Finset.mem_map]
  constructor
  · rintro ⟨_,⟨j,hj,rfl⟩,e⟩
    exact ⟨j,hj,by simpa only [coeff_reverse,revAt_invol] using e⟩
  · rintro ⟨j,hj,e⟩
    exact ⟨revAt P.natDegree j,⟨j,hj,rfl⟩,by simpa only [coeff_reverse,revAt_invol] using e⟩

/-- At the first fractional column at least two different unit rows supply positive mass. -/
theorem endpoint_partners {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3) :
    2≤(fiber (units A) (fracs B) (t+t)).card := by
  classical
  let S:=fiber (units A) (fracs B) (t+t)
  have ht:=P.first_weight
  have row:=P.equation (mem_support_iff.mpr (mem_fracs.mp ht.1).1)
  rw [ht.2.1] at row
  change (∑ x∈S,B.coeff x)+A.coeff t*(1-A.coeff t)=1 at row
  have pos : A.coeff t*(1-A.coeff t)<1 := by nlinarith only [P.below,sq_nonneg (A.coeff t)]
  change 2≤S.card
  by_contra! few
  have ne : S.Nonempty := by
    by_contra empty;rw [not_nonempty_iff_eq_empty.mp empty,sum_empty,zero_add] at row
    exact pos.ne row
  have c : S.card=1 := by have :=card_pos.mpr ne;omega
  obtain ⟨x,one⟩:=card_eq_one.mp c
  have inS : x∈S := by rw [one];simp
  have frac:=(mem_fiber.mp inS).1
  rw [one,sum_singleton] at row
  exact no_endpoint_mass P three (mem_image.mpr ⟨x,frac,by linarith only [row]⟩)

theorem first_inner_unit {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3) :
    ∃ a∈units A, 0<a ∧ a<t := by
  have large:=endpoint_partners P three
  obtain ⟨x,hx,y,hy,diff⟩:=Finset.one_lt_card.mp large
  obtain ⟨xf,a,ha,ea⟩:=mem_fiber.mp hx
  obtain ⟨yf,b,hb,eb⟩:=mem_fiber.mp hy
  have ax:=P.first_weight.2.2 x xf
  have by':=P.first_weight.2.2 y yf
  have nt : t∉units A := fun h=>P.fraction.2 (mem_units.mp h)
  have na : a≠t := fun e=>nt (e ▸ ha)
  have nb : b≠t := fun e=>nt (e ▸ hb)
  by_cases az : a=0
  · exact ⟨b,hb,by omega,by omega⟩
  · exact ⟨a,ha,by omega,by omega⟩

theorem inner_units {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3) :
    ∃ a∈units A, ∃ b∈units A, 0<a ∧ a<t ∧ t<b ∧ b<A.natDegree := by
  obtain ⟨a,ha,ap,at'⟩:=first_inner_unit P three
  obtain ⟨y,hy,yp,yt⟩:=first_inner_unit P.reflected (by rwa [reverse_values])
  have ylt : y<A.natDegree := by omega
  have value:=mem_units.mp hy
  rw [coeff_reverse,revAt_le ylt.le] at value
  exact ⟨a,ha,A.natDegree-y,mem_units.mpr value,ap,at',by omega,by omega⟩

/-- With at most four unit rows the two inner rows are forced and exhaust the units. -/
theorem four_unit_layout {A B : Poly} {t} (P : Single A B t) (three : (weightValues B).card=3)
    (cap : (units A).card≤4) :
    ∃ a b, 0<a ∧ a<t ∧ t<b ∧ b<A.natDegree ∧ units A={0,a,b,A.natDegree} := by
  classical
  obtain ⟨a,ha,b,hb,ap,at',tb,bd⟩:=inner_units P three
  let U : Finset Nat:={0,a,b,A.natDegree}
  have sub : U⊆units A := by
    intro x hx
    simp only [U,mem_insert,mem_singleton] at hx
    rcases hx with rfl|rfl|rfl|rfl
    · exact mem_units.mpr P.a0
    · exact ha
    · exact hb
    · exact mem_units.mpr P.ma.coeff_natDegree
  have c : U.card=4 := by
    simp [U,show 0≠a by omega,show 0≠b by omega,show 0≠A.natDegree by omega,
      show a≠b by omega,show a≠A.natDegree by omega,show b≠A.natDegree by omega]
  exact ⟨a,b,ap,at',tb,bd,(eq_of_subset_of_card_le sub (c.symm ▸ cap)).symm⟩
end Green28R18
