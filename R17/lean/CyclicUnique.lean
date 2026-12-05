import Mathlib.Algebra.Group.Pointwise.Finset.Basic

open scoped Pointwise
namespace Green28R17
open Finset

/-- Kemperman–Scherk for a unique zero representation. -/
theorem unique_zero_card {G : Type*} [AddCommGroup G] [DecidableEq G] (A B : Finset G)
    (a0 : 0∈A) (b0 : 0∈B) (unique : ∀ a∈A, ∀ b∈B, a+b=0 → b=0) :
    A.card+B.card≤(A+B).card+1 := by
  classical
  suffices aux : ∀ n, ∀ A B : Finset G, B.card=n → 0∈A → 0∈B →
      (∀ a∈A, ∀ b∈B, a+b=0 → b=0) → A.card+B.card≤(A+B).card+1 by
    exact aux _ A B rfl a0 b0 unique
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro A B size a0 b0 un
    by_cases sm : ∀ b∈B, b=0
    · have eq : B={0} := Finset.ext (fun b=>by
        constructor
        · intro h; simp [sm b h]
        · intro h; simpa only [mem_singleton.mp h] using b0)
      simp [eq]
    obtain ⟨b,hb,bn⟩ : ∃ b∈B, b≠0 := by push_neg at sm; exact sm
    have step : ∃ e∈A, ∃ p∈B, e+p∉A := by
      by_contra! closed
      let T:=A.image (fun x=>x+b)
      have sub : T⊆A := by
        intro x hx; obtain ⟨a,ha,rfl⟩ := mem_image.mp hx; exact closed a ha b hb
      have card : T.card=A.card := Finset.card_image_of_injective _ (fun _ _ eq=>add_right_cancel eq)
      have eq : T=A := Finset.eq_of_subset_of_card_le sub card.ge
      have h0 : 0∈T := eq ▸ a0
      obtain ⟨a,ha,s⟩ := mem_image.mp h0
      exact bn (un a ha b hb s)
    obtain ⟨e,he,p,hp,miss⟩ := step
    let E:=B.image (fun b=>e+b)
    let U:=A∪E
    let V:=B.filter (fun b=>e+b∈A)
    have v0 : 0∈V := mem_filter.mpr ⟨b0,by simpa using he⟩
    have small : V.card<B.card := by
      apply card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨filter_subset _ _,?_⟩)
      intro eq; have hit : p∈B.filter (fun b=>e+b∈A) := by rw [eq]; exact hp
      exact miss (mem_filter.mp hit).2
    have vs : V.image (fun b=>e+b)=A∩E := by
      ext x; constructor
      · intro h; obtain ⟨b,hb,rfl⟩ := mem_image.mp h
        exact mem_inter.mpr ⟨(mem_filter.mp hb).2,mem_image.mpr ⟨_,(mem_filter.mp hb).1,rfl⟩⟩
      · intro h; obtain ⟨ha,im⟩:=mem_inter.mp h
        obtain ⟨b,inB,rfl⟩:=mem_image.mp (show x∈B.image (fun b=>e+b) from im)
        exact mem_image.mpr ⟨_,mem_filter.mpr ⟨inB,ha⟩,rfl⟩
    have translate (S : Finset G) : (S.image (fun b=>e+b)).card=S.card :=
      Finset.card_image_of_injective _ (fun _ _ eq=>add_left_cancel eq)
    have cnt : U.card+V.card=A.card+B.card := by
      change (A∪E).card+V.card=A.card+B.card
      rw [←translate V,vs,card_union_add_card_inter,translate]
    have subset : U+V⊆A+B := by
      intro x hx; obtain ⟨a,ha,b,hb,rfl⟩:=Finset.mem_add.mp hx
      obtain ⟨hB,hA⟩ := mem_filter.mp hb
      rcases mem_union.mp ha with h|h
      · exact Finset.mem_add.mpr ⟨_,h,_,hB,rfl⟩
      obtain ⟨q,hq,rfl⟩:=mem_image.mp h
      exact Finset.mem_add.mpr ⟨_,hA,_,hq,by ac_rfl⟩
    have still : ∀ a∈U, ∀ b∈V, a+b=0 → b=0 := by
      intro a ha b hb eq
      obtain ⟨hB,hA⟩:=mem_filter.mp hb
      rcases mem_union.mp ha with h|h
      · exact un _ h _ hB eq
      obtain ⟨q,hq,rfl⟩:=mem_image.mp h
      have q0:=un _ hA _ hq (show (e+b)+q=0 by rw [←eq]; ac_rfl)
      have eb : e+b=0 := by simpa [q0] using eq
      exact un _ he _ hB eb
    have ind:=ih V.card (size ▸ small) U V rfl (mem_union_left _ a0) v0 still
    have := card_le_card subset
    omega
end Green28R17
