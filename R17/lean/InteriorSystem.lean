import SparseFractions

noncomputable section
open Finset Polynomial Green28
namespace Green28R17

/-- Necessary finite row system on the columns strictly between the two inactive ends. -/
def InteriorSystem (I : Finset Nat) (w : Nat→ℝ) (u : ℝ) : Prop :=
  0<u ∧ u<1 ∧ (∀ i∈I,0<w i ∧ w i<1) ∧ (u=1/2 ∨ ∃ i∈I,w i=u) ∧
  (∀ i∈I,∃ J⊆I.erase i,J.Nonempty ∧ u*w i+(∑ j∈J,w j)=1) ∧
  (∃ E⊆I,E.Nonempty ∧ (∑ j∈E,w j)=1-u*(1-u))

theorem Single.interior_system {A B : Poly} {t : Nat} (H : Single A B t) :
    ∃ I : Finset Nat,I.card+2=(fracs B).card ∧ InteriorSystem I B.coeff (A.coeff t) := by
  classical
  obtain ⟨first,wf,_⟩:=H.first_weight
  obtain ⟨l,last,tl,wl,_,inactive⟩:=H.inactive_ends
  let I:=((fracs B).erase t).erase l
  have lmem : l∈(fracs B).erase t := mem_erase.mpr ⟨Ne.symm tl,last⟩
  have members {j} (hj : j∈I) : j∈fracs B := (mem_erase.mp (mem_erase.mp hj).2).2
  have sub {z} (hz : z∈fracs B) : fiber (units A) (fracs B) (t+z)⊆I := by
    intro j hj
    exact mem_erase.mpr ⟨fun e=>(inactive z hz).2 (e ▸ hj),
      mem_erase.mpr ⟨fun e=>(inactive z hz).1 (e ▸ hj),(mem_fiber.mp hj).1⟩⟩
  have coord {z} (hz : z∈fracs B) := H.equation (mem_support_iff.mpr (mem_fracs.mp hz).1)
  have non {z} (hz : z∈fracs B) : (fiber (units A) (fracs B) (t+z)).Nonempty := by
    by_contra h
    have eq:=coord hz
    rw [not_nonempty_iff_eq_empty.mp h,sum_empty,zero_add] at eq
    exact (ne_of_lt <| lt_of_le_of_lt (mul_le_of_le_one_right H.positive.le (H.toNormalized.ub z)) H.below) eq
  refine ⟨I,?_,H.positive,H.below,?_,?_,?_,?_⟩
  · dsimp [I];rw [card_erase_of_mem lmem,card_erase_of_mem first];have :=H.at_least_five;omega
  · intro i hi
    have mem:=mem_fracs.mp (members hi)
    exact ⟨lt_of_le_of_ne (H.hb _) mem.1.symm,lt_of_le_of_ne (H.toNormalized.ub _) mem.2⟩
  · by_cases half : A.coeff t=1/2
    · exact Or.inl half
    obtain ⟨i,hi,v⟩:=H.compensating
    have diff : B.coeff i≠1-A.coeff t := by intro e;apply half;linarith
    exact Or.inr ⟨i,mem_erase.mpr ⟨fun e=>diff (e ▸ wl),mem_erase.mpr ⟨fun e=>diff (e ▸ wf),hi⟩⟩,v⟩
  · intro i hi
    have f:=members hi
    refine ⟨_,?_,non f,?_⟩
    · intro j hj;exact mem_erase.mpr ⟨fun e=>H.off_diagonal i (e ▸ hj),sub f hj⟩
    · rw [add_comm];exact coord f
  · refine ⟨_,sub first,non first,?_⟩
    have e:=coord first;rw [wf] at e;linarith only [e]

/-- The finite four-interior assertion is an explicit external proof obligation in R17. -/
theorem single_fraction_seven_of_four
    (exclude : ∀ I w u,I.card=4 → ¬InteriorSystem I w u)
    {A B : Poly} (ma : A.Monic) (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B)
    (bits : Binary (A*B)) (one : (fracs A).card=1) : 7≤(fracs B).card := by
  obtain ⟨a,b,U,V,su,sv,N⟩:=split_lowest ma mb ha hb bits
  have inj (c : Nat) : Function.Injective (c+·) := fun _ _ eq=>Nat.add_left_cancel eq
  rw [←su,fracs_shift,card_image_of_injective _ (inj a)] at one
  obtain ⟨t,ht⟩:=card_eq_one.mp one
  have S : Single U V t := ⟨N,ht⟩
  obtain ⟨I,c,sys⟩:=S.interior_system
  have miss : I.card≠4 := fun eq=>exclude I V.coeff (U.coeff t) eq sys
  rw [←sv,fracs_shift,card_image_of_injective _ (inj b)]
  have :=S.at_least_six
  omega

end Green28R17
