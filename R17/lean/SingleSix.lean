import InteriorPartners
import InteriorScalar
import SingleNormalize

noncomputable section
open Finset Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R16
namespace Green28R17

private theorem peel_sum (S : Finset Nat) (f : Nat→ℝ) (a : Nat) :
    (∑ j∈S,f j)=(∑ j∈S.erase a,f j)+(if a∈S then f a else 0) := by
  by_cases h : a∈S
  · rw [if_pos h,sum_erase_add _ _ h]
  · simp [h,erase_eq_of_not_mem h]

private theorem two_choices {S : Finset Nat} {u w : ℝ} {f : Nat→ℝ} {a b : Nat}
    (sub : S⊆{a,b}) (eq : (∑ j∈S,f j)+u*w=1) (lt : u*w<1) :
    PairChoice u w (f a) (f b) := by
  have empty : (S.erase a).erase b=∅ := by
    apply eq_empty_iff_forall_not_mem.mpr
    intro j hj
    obtain ⟨nb,hj⟩:=mem_erase.mp hj;obtain ⟨na,hj⟩:=mem_erase.mp hj
    simpa [na,nb] using sub hj
  rw [peel_sum S f a,peel_sum (S.erase a) f b,empty,sum_empty,zero_add] at eq
  unfold PairChoice
  split_ifs at eq <;> first | exact Or.inl (by linarith only [eq,lt]) |
    exact Or.inr (Or.inl (by linarith only [eq,lt])) | exact Or.inr (Or.inr (by linarith only [eq,lt]))

/-- Five fractional columns would leave a forbidden three-column interior. -/
theorem Single.at_least_six {A B : Poly} {t : Nat} (H : Single A B t) : 6≤(fracs B).card := by
  classical
  by_contra! small
  have five : (fracs B).card=5 := by have :=H.at_least_five;omega
  obtain ⟨first,wf,_⟩:=H.first_weight
  obtain ⟨l,last,tl,wl,_,inactive⟩:=H.inactive_ends
  let I:=((fracs B).erase t).erase l
  have lmem : l∈(fracs B).erase t := mem_erase.mpr ⟨Ne.symm tl,last⟩
  have count : I.card=3 := by dsimp [I];rw [card_erase_of_mem lmem,card_erase_of_mem first,five]
  have mask {z} (hz : z∈fracs B) : fiber (units A) (fracs B) (t+z)⊆I := by
    intro j hj
    refine mem_erase.mpr ⟨fun e=>(inactive z hz).2 (e ▸ hj),mem_erase.mpr ⟨fun e=>(inactive z hz).1 (e ▸ hj),?_⟩⟩
    exact (mem_fiber.mp hj).1
  have members {z} (h : z∈I) : z∈fracs B := (mem_erase.mp (mem_erase.mp h).2).2
  obtain ⟨p,hp,marked⟩ : ∃ p∈I, A.coeff t=1/2 ∨ B.coeff p=A.coeff t := by
    by_cases half : A.coeff t=1/2
    · obtain ⟨p,hp⟩:=card_pos.mp (show 0<I.card by omega);exact ⟨_,hp,Or.inl half⟩
    obtain ⟨p,hp,v⟩:=H.compensating
    have diff : B.coeff p≠1-A.coeff t := by intro e;apply half;linarith
    exact ⟨p,mem_erase.mpr ⟨fun e=>diff (e ▸ wl),mem_erase.mpr ⟨fun e=>diff (e ▸ wf),hp⟩⟩,Or.inr v⟩
  have two : (I.erase p).card=2 := by rw [card_erase_of_mem hp,count]
  obtain ⟨q,r,_,set⟩:=card_eq_two.mp two
  have cover : I={p,q,r} := by rw [←set,insert_erase hp]
  have hq : q∈I := by rw [cover];simp
  have hr : r∈I := by rw [cover];simp
  have read {z a b} (hz : z∈I) (whole : I={z,a,b}) :
      PairChoice (A.coeff t) (B.coeff z) (B.coeff a) (B.coeff b) := by
    have f:=members hz
    have ineq : A.coeff t*B.coeff z<1 := lt_of_le_of_lt
      (mul_le_of_le_one_right H.positive.le (H.toNormalized.ub _)) H.below
    apply two_choices (lt:=ineq) (eq:=H.equation (mem_support_iff.mpr (mem_fracs.mp f).1))
    intro j hj
    have p:=mask f hj
    have ne : j≠z := fun e=>H.off_diagonal z (e ▸ hj)
    simpa only [whole,mem_insert,mem_singleton,ne,false_or] using p
  let S:=fiber (units A) (fracs B) (t+t)
  have e:=H.equation (mem_support_iff.mpr (mem_fracs.mp first).1)
  change (∑ j∈S,B.coeff j)+A.coeff t*B.coeff t=1 at e
  rw [wf] at e
  have bound : S⊆{p,q,r} := cover ▸ mask first
  have endpoint:=three_choices B.coeff S p q r bound
  rw [show (∑ j∈S,B.coeff j)=1-A.coeff t*(1-A.coeff t) by linarith only [e]] at endpoint
  exact three_interiors H.positive H.below (read hp cover)
    (read hq (by rw [cover];ext i;simp only [mem_insert,mem_singleton];tauto))
    (read hr (by rw [cover];ext i;simp only [mem_insert,mem_singleton];tauto)) endpoint marked

/-- The six-column restriction allows arbitrary initial zero coefficients in either factor. -/
theorem single_fraction_six {A B : Poly} (ma : A.Monic) (mb : B.Monic)
    (ha : Nonneg A) (hb : Nonneg B) (bits : Binary (A*B)) (one : (fracs A).card=1) :
    6≤(fracs B).card := by
  obtain ⟨a,b,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have inj (c : Nat) : Function.Injective (c+·) := fun _ _ eq=>Nat.add_left_cancel eq
  rw [←su,fracs_shift,card_image_of_injective _ (inj a)] at one
  obtain ⟨t,ht⟩:=card_eq_one.mp one
  have S : Single U V t := ⟨N,ht⟩
  rw [←sv,fracs_shift,card_image_of_injective _ (inj b)]
  exact S.at_least_six

end Green28R17
