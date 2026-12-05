import FractionRows
import SupportSixteen

noncomputable section
open Polynomial Finset Green28
namespace Green28R17.Single
variable {A B : Poly} {t : Nat} (H : Single A B t)
include H

theorem ends : 0<t ∧ t<A.natDegree := by
  have le:=le_natDegree_of_ne_zero H.fraction.1
  have lo : t≠0 := fun e=>H.fraction.2 (e ▸ H.a0)
  have hi : t≠A.natDegree := fun e=>H.fraction.2 (e ▸ H.ma.coeff_natDegree)
  omega

theorem two_units : 2≤(units A).card :=
  Finset.one_lt_card.mpr ⟨0,mem_units.mpr H.a0,_,mem_units.mpr H.ma.coeff_natDegree,by have :=H.ends;omega⟩

theorem axis_budget : (units B).card≤(fracs B).card ∧
    B.eval 1≤(fracs B).card+(units B).card*(1-A.coeff t) := by
  classical
  let V:=units B
  let J:=fracs B
  let G:=fun z=>fiber (units A) J (t+z)
  let C:=V.biUnion G
  have eq {z} (hz : z∈V) : ∑ j∈G z,B.coeff j=1-A.coeff t := by
    have e:=H.equation (mem_support_iff.mpr (show B.coeff z≠0 by rw [mem_units.mp hz];exact one_ne_zero))
    rw [mem_units.mp hz,mul_one] at e
    change (∑ j∈fiber (units A) (fracs B) (t+z),B.coeff j)=1-A.coeff t
    linarith
  have dis : (↑V : Set Nat).PairwiseDisjoint G := fun _ ha _ hb ne=>H.groups_disjoint ha hb ne
  have sub : C⊆J := by
    intro j hj;obtain ⟨z,_,hj⟩:=mem_biUnion.mp hj; exact (mem_fiber.mp hj).1
  have use : V.card≤C.card := by
    rw [show C=V.biUnion G from rfl,card_biUnion dis]
    calc
      _=∑ _z∈V,1 := by simp
      _≤_ := by
        apply sum_le_sum
        intro z hz
        by_contra! bad
        have empty : G z=∅ := card_eq_zero.mp (by omega)
        have q:=eq hz;rw [empty,sum_empty] at q;have :=H.below;linarith
  have inJ:=card_le_card sub
  have weight : ∑ j∈C,B.coeff j=(V.card:ℝ)*(1-A.coeff t) := by
    rw [show C=V.biUnion G from rfl,sum_biUnion dis]
    calc
      _=∑ _z∈V,(1-A.coeff t) := sum_congr rfl (fun _ h=>eq h)
      _=_ := by simp
  have rest : (∑ j∈J\C,B.coeff j)≤((J\C).card:ℝ) := by
    calc
      _≤∑ _j∈J\C,(1:ℝ) := sum_le_sum (fun j _=>H.toNormalized.ub j)
      _=_ := by simp
  have total:=sum_sdiff sub (f:=B.coeff)
  have size:=card_sdiff_add_card_eq_card sub
  have amount : (((J\C).card:Nat):ℝ)+(C.card:ℝ)=J.card := by exact_mod_cast size
  have use' : (V.card:ℝ)≤C.card := by exact_mod_cast use
  refine ⟨use.trans inJ,?_⟩
  rw [eval_weights]
  change (V.card:ℝ)+(∑ j∈J,B.coeff j)≤J.card+V.card*(1-A.coeff t)
  linarith

theorem support_upper :
    (A*B).support.card<2*(units A).card*(fracs B).card := by
  have ⟨inj,est⟩:=H.axis_budget
  have ua:=H.positive;have ub:=H.below
  have shape : A.eval 1=(units A).card+A.coeff t := by rw [eval_weights,H.sole,sum_singleton]
  have mass:=binary_mass H.bits
  rw [Polynomial.eval_mul,shape] at mass
  have hu : (2:ℝ)≤(units A).card := by exact_mod_cast H.two_units
  have mb0 : 0∈units B := mem_units.mpr H.b0
  have mpos : 0<(fracs B).card := lt_of_lt_of_le (card_pos.mpr ⟨_,mb0⟩) inj
  have mp : (0:ℝ)<(fracs B).card := by exact_mod_cast mpos
  have gle : (units B).card*(1-A.coeff t)≤(fracs B).card*(1-A.coeff t) :=
    mul_le_mul_of_nonneg_right (by exact_mod_cast inj) (by linarith)
  have pos : 0<(units A).card+A.coeff t := by linarith
  have up:=mul_le_mul_of_nonneg_left (est.trans (add_le_add_left gle _)) pos.le
  have strict:=mul_pos (mul_pos ua (show 0<(units A).card-2+A.coeff t by linarith)) mp
  have final : ((A*B).support.card:ℝ)<2*(units A).card*(fracs B).card := by nlinarith
  exact_mod_cast final

theorem two_unit_small {hm : (fracs B).card≤4} (hu : (units A).card=2) : False := by
  have cap:=H.support_upper;rw [hu] at cap
  have fair:=Green28R16.fair_of_support_card_le_sixteen (A*B) H.bits (by omega)
  have bin:=(fair A B H.ma H.mb H.ha H.hb rfl).1 t
  exact bin.elim H.fraction.1 H.fraction.2
end Green28R17.Single
