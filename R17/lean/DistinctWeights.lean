import EqualWeights

noncomputable section
open Finset Polynomial Green28
namespace Green28R17

def weightValues (B : Poly) : Finset ℝ := (fracs B).image B.coeff

namespace Single
variable {A B : Poly} {t : Nat} (H : Single A B t)
include H

theorem distinct_count :
    2≤(weightValues B).card ∧ (weightValues B).card<(fracs B).card := by
  classical
  obtain ⟨ft,wf,lo⟩:=H.first_weight
  obtain ⟨l,fl,wl,hi⟩:=H.last_weight
  obtain ⟨p,fp,other⟩:=H.unequal_weights
  have diff : B.coeff p≠B.coeff t := by rwa [wf]
  constructor
  · exact one_lt_card.mpr ⟨_,mem_image_of_mem _ fp,_,mem_image_of_mem _ ft,diff⟩
  · change ((fracs B).image B.coeff).card<(fracs B).card
    apply lt_of_le_of_ne card_image_le
    intro eq
    have inj:=card_image_iff.mp eq
    have same : t=l := inj ft fl (wf.trans wl.symm)
    have low:=lo p fp;have high:=hi p fp
    exact diff (congrArg B.coeff (show p=t by omega))

/-- Each distinct weight gives an actual row of an integral eigenvalue equation. -/
theorem integer_weight_rows :
    ∀ w∈weightValues B,∃ row : ℝ→ℤ,
      ∑ x∈weightValues B,(row x:ℝ)*x=A.coeff t*w := by
  classical
  let T:=weightValues B
  let u:=A.coeff t
  let v:=1-u
  have ⟨ft,wf,_⟩:=H.first_weight
  obtain ⟨p,fp,wp⟩:=H.compensating
  have ut : u∈T := mem_image.mpr ⟨p,fp,wp⟩
  have vt : v∈T := mem_image.mpr ⟨t,ft,wf⟩
  let delta : ℝ→ℝ→ℤ:=fun z x=>if z=x then 1 else 0
  have unit (z : ℝ) (hz : z∈T) : ∑ x∈T,(delta z x:ℝ)*x=z := by
    simp [delta,ite_mul,Finset.sum_ite_eq,hz]
  intro w hw
  obtain ⟨i,fi,ew⟩:=mem_image.mp hw
  let S:=fiber (units A) (fracs B) (t+i)
  let N : ℝ→Nat:=fun x=>(S.filter (fun j=>B.coeff j=x)).card
  have maps : ∀ j∈S,B.coeff j∈T := fun j hj=>mem_image_of_mem _ (mem_fiber.mp hj).1
  have group : ∑ x∈T,(N x:ℝ)*x=∑ j∈S,B.coeff j := by
    refine Eq.trans (sum_congr rfl ?_) (sum_fiberwise_of_maps_to maps B.coeff)
    intro x _
    calc
      _=∑ _j∈S.filter (fun j=>B.coeff j=x),x := by simp [N]
      _=_ := sum_congr rfl (fun _ hj=>(mem_filter.mp hj).2.symm)
  have E:=H.equation (mem_support_iff.mpr (mem_fracs.mp fi).1)
  change (∑ j∈S,B.coeff j)+u*B.coeff i=1 at E
  rw [ew] at E
  refine ⟨fun x=>delta u x+delta v x-(N x:ℤ),?_⟩
  change ∑ x∈T,((delta u x+delta v x-(N x:ℤ):ℤ):ℝ)*x=u*w
  simp only [Int.cast_sub,Int.cast_add,Int.cast_natCast,sub_mul,add_mul,sum_sub_distrib,sum_add_distrib]
  rw [unit u ut,unit v vt,group];dsimp [v];linarith only [E]

end Single
end Green28R17
