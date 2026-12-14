import TenSpectrum26
import RealOverlap22
import CornerEquality

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R06 Green28R16 Green28R17
namespace Green28R27

theorem split_card (P : Poly) :
    P.support.card=(units P).card+(fracs P).card := by
  rw [←parts P,card_union_of_disjoint (parts_disjoint P)]

/-- Erasing the first occurrence still leaves every fractional value. -/
theorem spare_position {A B : Poly} {t : ℕ} (S : Single A B t) :
    ((fracs B).erase t).image B.coeff=weightValues B := by
  obtain ⟨_,wt,first⟩:=S.first_weight
  obtain ⟨y,hy,wy,last⟩:=S.last_weight
  have ne : y≠t := by
    intro eq
    have sub : fracs B⊆{t}:=by
      intro i hi
      have :=first _ hi
      have :=last _ hi
      exact mem_singleton.mpr (by omega)
    have b:=card_le_card sub
    rw [card_singleton] at b
    have :=S.at_least_five
    omega
  apply Subset.antisymm (image_mono B.coeff (erase_subset _ _))
  intro z hz
  obtain ⟨j,hj,rfl⟩:=mem_image.mp hz
  by_cases h : j=t
  · exact mem_image.mpr ⟨y,mem_erase.mpr ⟨ne,hy⟩,by rw [h,wy,wt]⟩
  exact mem_image.mpr ⟨j,mem_erase.mpr ⟨h,hj⟩,rfl⟩

theorem extra_position {A B : Poly} {t : ℕ} (S : Single A B t) :
    (weightValues B).card+1≤(fracs B).card := by
  have h:=card_image_le (s:=(fracs B).erase t) (f:=B.coeff)
  rw [spare_position S] at h
  have :=card_erase_add_one S.first_weight.1
  omega

theorem two_positions {A B : Poly} {t : ℕ} (S : Single A B t)
    (least : ∀i∈units A,i≠0 → A.natDegree≤i) :
    B.coeff (2*t)=1-A.coeff t*(1-A.coeff t) ∧
    B.coeff (A.natDegree+t)=A.coeff t ∧ A.coeff t<1/2 := by
  have e:=S.ends
  have top:=mem_units.mpr S.ma.coeff_natDegree
  obtain ⟨v,l⟩:=Green28R22.near_double S top (by omega) least (by omega)
  exact ⟨v,(S.least_unit_contact top (by omega) least).2,l⟩

private theorem reflect_slot {B : Poly} {j : ℕ} {v : ℝ}
    (b : B.reverse.coeff j=v) (v0 : v≠0) (v1 : v≠1) :
    ∃ z∈fracs B, z+j=B.natDegree ∧ B.coeff z=v := by
  have h : j∈fracs B.reverse:=mem_fracs.mpr ⟨by rwa [b],by rwa [b]⟩
  rw [fracs_reverse,mem_map] at h
  obtain ⟨z,hz,e⟩:=h
  have le:=le_natDegree_of_ne_zero (mem_fracs.mp hz).1
  rw [coeff_reverse,←e,revAt_invol] at b
  rw [revAt_le le] at e
  exact ⟨z,hz,by omega,b⟩

/-- After removing the first 1-u, injectivity would require both degree ratios 2 and 3. -/
theorem trinomial_repeats {A B : Poly} {t : ℕ} (S : Single A B t)
    (two : (units A).card=2) :
    (weightValues B).card+2≤(fracs B).card := by
  classical
  have en:=S.ends
  have ends : units A={0,A.natDegree} := by
    symm
    apply eq_of_subset_of_card_le
    · intro i hi
      rcases mem_insert.mp hi with h|h
      · exact h ▸ mem_units.mpr S.a0
      · exact (mem_singleton.mp h) ▸ mem_units.mpr S.ma.coeff_natDegree
    rw [two,card_insert_of_not_mem (by simp;omega),card_singleton]
  obtain ⟨w,u,small⟩:=two_positions S (by
    intro i hi ne
    rw [ends,mem_insert,mem_singleton] at hi
    omega)
  obtain ⟨rw',ru,_⟩:=two_positions S.reflected (by
    intro i hi ne
    by_contra! bad
    have deg : A.reverse.natDegree=A.natDegree:=Green28R22.reverse_degree_eq S.a0
    have hi' := mem_units.mp hi
    rw [coeff_reverse,revAt_le (by omega)] at hi'
    have j:=mem_units.mpr hi'
    rw [ends,mem_insert,mem_singleton] at j
    omega)
  rw [Green28R25.reversed_weight S] at rw' ru
  rw [Green28R22.reverse_degree_eq S.a0] at ru
  have u0:=S.positive
  have u1:=S.below
  have w0 : 1-A.coeff t*(1-A.coeff t)≠0:=by nlinarith [sq_nonneg (A.coeff t)]
  have w1 : 1-A.coeff t*(1-A.coeff t)≠1:=by
    have p:=mul_pos u0 (sub_pos.mpr u1)
    linarith
  obtain ⟨i,hi,ei,wi⟩:=reflect_slot rw' w0 w1
  obtain ⟨j,hj,ej,uj⟩:=reflect_slot ru S.fraction.1 S.fraction.2
  have low:=S.first_weight.2.1
  have it : i≠t:=by
    intro e
    rw [e,low] at wi
    nlinarith [sq_pos_of_pos u0]
  have jt : j≠t:=by intro e;rw [e,low] at uj;linarith
  by_contra! bad
  have bound:=extra_position S
  have :=card_erase_add_one S.first_weight.1
  have inject : Set.InjOn B.coeff ↑((fracs B).erase t):=by
    apply card_image_iff.mp
    rw [spare_position S]
    omega
  have h₂ : 2*t∈fracs B:=mem_fracs.mpr ⟨by rwa [w],by rwa [w]⟩
  have h₃ : A.natDegree+t∈fracs B:=mem_fracs.mpr (by rw [u];exact S.fraction)
  have same₂:=inject (mem_erase.mpr ⟨it,hi⟩) (mem_erase.mpr ⟨by omega,h₂⟩) (wi.trans w.symm)
  have same₃:=inject (mem_erase.mpr ⟨jt,hj⟩) (mem_erase.mpr ⟨by omega,h₃⟩) (uj.trans u.symm)
  omega

end Green28R27
