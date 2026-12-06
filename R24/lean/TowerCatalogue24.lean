import FirstColumns24

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22
namespace Green28R24

def loc (r a k : ℕ) (side : Bool) := k*r+(if side then a else 0)

theorem tower_rep {A B : Poly} {r a : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i) (k : ℕ) (s : Bool) :
    Rep (A.coeff r) k (towerLead k s) (B.coeff (loc r a k s)) := by
  cases s
  · simpa [towerLead,loc] using first_tower S k
  · simpa [towerLead,loc] using second_tower S au ap least k

theorem saturated_towers {A B : Poly} {r a : ℕ} (S : Single A B r) (au : a∈units A) (ap : a≠0)
    (least : ∀i∈units A,i≠0 → a≤i)
    (full : (weightValues B).card=2*((minpoly ℤ (A.coeff r)).natDegree-1))
    {x : ℝ} (mem : x∈weightValues B) :
    ∃k,0<k ∧ k<(minpoly ℤ (A.coeff r)).natDegree ∧ ∃s:Bool,B.coeff (loc r a k s)=x := by
  classical
  let n:=(minpoly ℤ (A.coeff r)).natDegree
  let I:=Fin (n-1) × Bool
  let layer (i:I):=i.1.val+1
  have pos (i:I): 0<layer i:=Nat.succ_pos _
  have bound (i:I):layer i<n:=by have:=i.1.isLt;dsimp [layer];omega
  let value (i:I) : ↥(weightValues B):=⟨_,mem_image_of_mem _ (fractional_rep S (pos i) (bound i)
    (lead_nonzero (pos i) _) (tower_rep S au ap least (layer i) i.2))⟩
  have hi:=factor_integral S.ma S.mb S.bits r
  have inj : Function.Injective value:=by
    intro i j e
    have ev : B.coeff (loc r a (layer i) i.2)=B.coeff (loc r a (layer j) j.2):=congrArg Subtype.val e
    have r₁:=tower_rep S au ap least (layer i) i.2
    rw [ev] at r₁
    have tag:=degrees_and_leads hi (bound i) (bound j) (lead_nonzero (pos i) _) (lead_nonzero (pos j) _)
      r₁ (tower_rep S au ap least (layer j) j.2)
    have eq : layer i=layer j:=congrArg Prod.fst tag
    have side : towerLead (layer i) i.2=towerLead (layer j) j.2:=congrArg Prod.snd tag
    rw [eq] at side
    exact Prod.ext (Fin.ext (Nat.add_right_cancel eq)) (lead_injective _ side)
  have onto:=(Fintype.bijective_iff_injective_and_card value).mpr ⟨inj,by simp [I,n,full,Nat.mul_comm]⟩
  obtain ⟨i,e⟩:=onto.2 ⟨x,mem⟩
  exact ⟨layer i,pos i,bound i,i.2,congrArg Subtype.val e⟩

theorem saturated_read {A B : Poly} {r a k i : ℕ} {c : ℤ} (S : Single A B r) (au : a∈units A)
    (ap : a≠0) (least : ∀j∈units A,j≠0 → a≤j)
    (full : (weightValues B).card=2*((minpoly ℤ (A.coeff r)).natDegree-1))
    (kp : 0<k) (kn : k<(minpoly ℤ (A.coeff r)).natDegree) (nz : c≠0)
    (rep : Rep (A.coeff r) k c (B.coeff i)) :
    ∃s:Bool,c=towerLead k s ∧ B.coeff i=B.coeff (loc r a k s) := by
  obtain ⟨l,lp,ln,s,eq⟩:=saturated_towers S au ap least full (mem_image_of_mem _ (fractional_rep S kp kn nz rep))
  have z:=tower_rep S au ap least l s
  rw [eq] at z
  have tags:=degrees_and_leads (factor_integral S.ma S.mb S.bits r) kn ln nz (lead_nonzero lp s) rep z
  have eqk : k=l:=congrArg Prod.fst tags
  subst l
  exact ⟨s,congrArg Prod.snd tags,eq.symm⟩

end Green28R24
