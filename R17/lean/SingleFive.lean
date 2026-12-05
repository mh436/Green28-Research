import FourScalars
import EqualWeights

noncomputable section
open Finset Polynomial Green28
namespace Green28R17.Single
variable {A B : Poly} {t : Nat} (H : Single A B t)
include H

private theorem options_at {i a b c : Nat} (hi : i∈fracs B)
    (cover : ∀ j∈fracs B,j≠i → j∈({a,b,c}:Finset Nat)) :
    Sub3 (1-A.coeff t*B.coeff i) (B.coeff a) (B.coeff b) (B.coeff c) := by
  let S:=fiber (units A) (fracs B) (t+i)
  have eq:=H.equation (mem_support_iff.mpr (mem_fracs.mp hi).1)
  have sum : (∑ j∈S,B.coeff j)=1-A.coeff t*B.coeff i := by dsimp [S];linarith only [eq]
  rw [←sum]
  apply three_choices
  intro j hj
  obtain ⟨hf,a,ha,e⟩:=mem_fiber.mp hj
  exact cover _ hf (fun h=>H.fraction.2 ((show a=t by omega) ▸ mem_units.mp ha))

omit H in
private theorem fourth_slot {f l p} (hf : f∈fracs B) (hl : l∈fracs B) (hp : p∈fracs B)
    (fl : f≠l) (fp : f≠p) (lp : l≠p) (cap : (fracs B).card≤4) :
    ∃ q, fracs B⊆{f,l,p,q} ∧ (q∈fracs B ∨ B.coeff q=0) := by
  classical
  by_cases subset : fracs B⊆{f,l,p}
  · refine ⟨B.natDegree+1,?_,Or.inr (coeff_eq_zero_of_natDegree_lt (by omega))⟩
    intro j hj;have :=subset hj;simp only [mem_insert,mem_singleton] at *;tauto
  obtain ⟨q,hq,other⟩:=not_subset.mp subset
  refine ⟨q,?_,Or.inl hq⟩
  have contained : ({f,l,p,q}:Finset Nat)⊆fracs B := by
    intro j hj;simp only [mem_insert,mem_singleton] at hj
    rcases hj with rfl|rfl|rfl|rfl <;> assumption
  simp only [mem_insert,mem_singleton,not_or] at other
  have card : ({f,l,p,q}:Finset Nat).card=4 := by
    simp [fl,fp,lp,Ne.symm other.1,Ne.symm other.2.1,Ne.symm other.2.2]
  exact (eq_of_subset_of_card_le contained (by omega)).superset

/-- No bound on the number of unit coefficients or the degrees is required. -/
theorem at_least_five : 5≤(fracs B).card := by
  classical
  by_contra! few
  obtain ⟨hf,wf,first⟩:=H.first_weight
  obtain ⟨l,hl,wl,last⟩:=H.last_weight
  obtain ⟨j,hj,diff⟩:=H.unequal_weights
  have fl : t≠l := by
    intro e;have lo:=first j hj;have hi:=last j hj
    apply diff;rw [show j=t by omega];exact wf
  obtain ⟨p,hp,fp,lp,kind⟩ : ∃ p∈fracs B, t≠p ∧ l≠p ∧ (A.coeff t=1/2 ∨ B.coeff p=A.coeff t) := by
    by_cases half : A.coeff t=1/2
    · exact ⟨j,hj,fun e=>diff (e ▸ wf),fun e=>diff (e ▸ wl),Or.inl half⟩
    obtain ⟨p,hp,w⟩:=H.compensating
    have ne : B.coeff p≠1-A.coeff t := by rw [w];intro e;apply half;linarith
    exact ⟨p,hp,fun e=>ne (e ▸ wf),fun e=>ne (e ▸ wl),Or.inr w⟩
  obtain ⟨q,sub,qstate⟩:=fourth_slot hf hl hp fl fp lp (by omega)
  have endRow:=H.options_at (a:=l) (b:=p) (c:=q) hf (by
    intro j hj ne;have :=sub hj;simp only [mem_insert,mem_singleton] at *;tauto)
  have pRow:=H.options_at (a:=t) (b:=l) (c:=q) hp (by
    intro j hj ne;have :=sub hj;simp only [mem_insert,mem_singleton] at *;tauto)
  have qRow (pos : 0<B.coeff q) : Sub3 (1-A.coeff t*B.coeff q) (B.coeff t) (B.coeff l) (B.coeff p) := by
    apply H.options_at (qstate.resolve_right pos.ne')
    intro j hj ne;have :=sub hj;simp only [mem_insert,mem_singleton] at *;tauto
  rw [wf,wl] at endRow pRow
  simp only [wf,wl] at qRow
  have pq:=lt_of_le_of_ne (H.hb p) (mem_fracs.mp hp).1.symm
  have pl:=lt_of_le_of_ne (H.toNormalized.ub p) (mem_fracs.mp hp).2
  by_cases half : A.coeff t=1/2
  · have ql : B.coeff q<1 := by
      rcases qstate with h|h
      · exact lt_of_le_of_ne (H.toNormalized.ub q) (mem_fracs.mp h).2
      · rw [h];norm_num
    rw [half] at endRow pRow
    simp only [half] at qRow
    apply half_four pq pl (H.hb q) ql
    · convert endRow using 1 <;> norm_num
    · convert pRow using 1 <;> ring
    · intro h;convert qRow h using 1 <;> ring
  · have w:=kind.resolve_left half
    rw [w] at endRow pRow
    simp only [w] at qRow
    exact unequal_four H.positive H.below half (H.hb q) endRow pRow qRow
end Green28R17.Single
