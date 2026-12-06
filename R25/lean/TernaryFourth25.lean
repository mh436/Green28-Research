import TernaryShift25

noncomputable section
open Polynomial Finset Green28 Green28R17 Green28R21 Green28R22 Green28R24
namespace Green28R25.Trio
variable {A B:Poly} {r d:ℕ} (H:Trio A B r d)
include H

theorem fourth_bonus (L:Index A B r d 3) (dg:5≤(minpoly ℤ (A.coeff r)).natDegree) :
    ∃v∈weightValues B,Rep (A.coeff r) 4 (-4) v ∧ v≠B.coeff (4*r+d) :=by
  let e:ℕ:=2*d-3*r
  have pos:3*r<2*d:=(L.entry (by decide)).1
  have off:(e:ℤ)=2*(d:ℤ)-3*r:=by dsimp [e];omega
  have entry:f A B (e:ℤ)=1:=by rw [off];exact (L.entry (by decide)).2
  have shifted:=H.shifted_third off entry dg
  let j:=4*r+d+e
  let z:=f A B (j:ℤ)-f A B ((4*r+d:ℕ):ℤ)
  have R:=H.actual (j:ℤ)
  have Q:=H.actual ((4*r+d:ℕ):ℤ)
  have first:b B ((j:ℤ)-r)=b B (((4*r+d:ℕ):ℤ)-r):=by
    dsimp [j];push_cast
    rwa [show 4*(r:ℤ)+d+e-r=3*r+d+e by ring,show 4*(r:ℤ)+d-r=3*r+d by ring]
  rw [first] at R
  have last: b B ((j:ℤ)-d)=B.coeff (1*r+2*d):=by
    rw [b,show (j:ℤ)-d=((1*r+2*d:ℕ):ℤ) by dsimp [j];push_cast;omega,atZ_nat]
  rw [last] at R
  rw [show b B (((4*r+d:ℕ):ℤ)-d)=B.coeff (4*r) by rw [b,show ((4*r+d:ℕ):ℤ)-d=((4*r:ℕ):ℤ) by push_cast;ring,atZ_nat]] at Q
  have relation:B.coeff j=B.coeff (4*r+d)+(z:ℝ)-(B.coeff (1*r+2*d)-B.coeff (4*r)):=by
    dsimp only [z];rw [Int.cast_sub]
    simp only [b,f,atZ_nat] at R Q ⊢
    linarith only [R,Q]
  obtain ⟨du,dp,dl⟩:=H.unit_inputs
  have base:=second_tower H.S du dp dl 4
  have p:=rep_sub (H.column_rep L (by decide) 1) (first_tower H.S 4)
  norm_num at p base
  have rep:=rep_sub (rep_add base (rep_integer (A.coeff r) (by decide : 0<4) z)) p
  norm_num only [add_zero,sub_zero] at rep
  simp only [one_mul] at relation
  rw [←relation] at rep
  refine ⟨_,mem_image_of_mem _ (fractional_rep H.S (by decide : 0<4) (by omega) (by decide) rep),rep,?_⟩
  intro eq
  have distinct:=H.noninteger_difference L (by decide) (by decide : 0<1) (by omega) z
  apply distinct
  simp only [one_mul]
  rw [eq] at relation
  linarith only [relation]

theorem last_bound (L:Index A B r d 3) (dg:5≤(minpoly ℤ (A.coeff r)).natDegree) :
    3*(minpoly ℤ (A.coeff r)).natDegree-5≤(weightValues B).card :=by
  classical
  obtain ⟨v,vm,vr,diff⟩:=H.fourth_bonus L dg
  obtain ⟨du,dp,dl⟩:=H.unit_inputs
  let n:=(minpoly ℤ (A.coeff r)).natDegree
  let T:=(weightValues B).erase v
  have hi:=factor_integral H.S.ma H.S.mb H.S.bits r
  have towers (k:ℕ) (kp:0<k) (kn:k<n) (s:Bool):B.coeff (loc r d k s)∈T:=by
    have rep:=tower_rep H.S du dp dl k s
    apply mem_erase.mpr
    refine ⟨?_,mem_image_of_mem _ (fractional_rep H.S kp kn (lead_nonzero kp s) rep)⟩
    intro eq
    rw [eq] at rep
    have tags:=degrees_and_leads hi kn (show 4<(minpoly ℤ (A.coeff r)).natDegree by omega)
      (lead_nonzero kp s) (by decide) rep vr
    have same:k=4:=congrArg Prod.fst tags
    subst k
    have w:towerLead 4 s= -4:=congrArg Prod.snd tags
    cases s
    · norm_num [towerLead] at w
    · exact diff (by simpa [loc] using eq.symm)
  have added (k:ℕ) (kp:0<k) (kn:k+3<n):ExtraIn A B r d (k+3) T:=by
    have rep:=H.column_rep L (by decide) k
    have nz:(-1:ℤ)^(k+3)≠0:=pow_ne_zero _ (by decide)
    have live:=mem_image_of_mem B.coeff (fractional_rep H.S (by omega) kn nz rep)
    refine ⟨_,mem_erase.mpr ⟨?_,live⟩,_,nz,rep,?_⟩
    · intro eq;rw [eq] at rep
      have tags:=degrees_and_leads hi kn (show 4<(minpoly ℤ (A.coeff r)).natDegree by omega) nz (by decide) rep vr
      have same:k+3=4:=congrArg Prod.fst tags
      have val:(-1:ℤ)^(k+3)= -4:=congrArg Prod.snd tags
      rw [same] at val;norm_num at val
    · intro s eq
      have other:=tower_rep H.S du dp dl (k+3) s
      rw [←eq] at other
      have side:=lead_injective (k+3) (show towerLead (k+3) false=towerLead (k+3) s from rep_unique hi kn rep other)
      subst s
      exact H.noninteger_difference L (by decide) kp kn 0 (by simpa [loc] using eq)
  have all (l:ℕ) (mem:l∈Ico 4 n):ExtraIn A B r d l T:=by
    obtain ⟨lo,up⟩:=mem_Ico.mp mem
    have h:=added (l-3) (by omega) (by dsimp [n] at *;omega)
    rwa [show l-3+3=l by omega] at h
  have c:=count_in H.S du dp dl (Ico 4 n) (fun _ h=>⟨by have :=(mem_Ico.mp h).1;omega,(mem_Ico.mp h).2⟩) T towers all
  rw [Nat.card_Ico] at c
  dsimp [T,n] at c
  rw [card_erase_of_mem vm] at c
  omega

theorem spectrum (dg:5≤(minpoly ℤ (A.coeff r)).natDegree) :
    3*(minpoly ℤ (A.coeff r)).natDegree-5≤(weightValues B).card :=by
  obtain ⟨j,jb,one,tail⟩:=H.column_index
  let L:Index A B r d j:=⟨jb,one,tail⟩
  by_cases empty:j=0
  · have h:=H.empty_bound L empty;omega
  by_cases last:j=3
  · subst j;exact H.last_bound L dg
  obtain ⟨du,dp,dl⟩:=H.unit_inputs
  have all (i:ℕ) (low:j+1≤i) (kn:i<(minpoly ℤ (A.coeff r)).natDegree):Extra A B r d i:=by
    have e:=H.labelled_extra L (by omega) (k:=i-j) (by omega) (by omega)
    rwa [show i-j+j=i by omega] at e
  have c:=interval_count H.S du dp dl (L:=j+1) (by omega) all
  dsimp only at c;omega

end Green28R25.Trio
