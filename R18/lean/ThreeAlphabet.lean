import RationalStep

noncomputable section
open Finset Polynomial Green28 Green28R17
namespace Green28R18

structure Alphabet (u w : ℝ) : Prop where
  up : 0 < u
  ub : u < 1
  wp : 0 < w
  wb : w < 1
  wu : w ≠ u
  wv : w ≠ 1-u
  irr : NoRat u

theorem alphabet_of_three {A B : Poly} {t} (P : Single A B t)
    (three : (weightValues B).card=3) :
    ∃ w, Alphabet (A.coeff t) w ∧ w∈weightValues B ∧
      ∀ x∈weightValues B, x=A.coeff t ∨ x=1-A.coeff t ∨ x=w := by
  classical
  let T:=weightValues B
  let u:=A.coeff t
  let v:=1-u
  have irr:=fractional_irrational P
  have ne : u≠v := by
    intro h
    apply irr (1/2)
    norm_num
    change u=1-u at h
    change u=1/2
    linarith only [h]
  obtain ⟨i,fi,ei⟩:=P.compensating
  have ut : u∈T := mem_image.mpr ⟨i,fi,ei⟩
  have vt : v∈T := mem_image.mpr ⟨t,P.first_weight.1,P.first_weight.2.1⟩
  have ve : v∈T.erase u := mem_erase.mpr ⟨ne.symm,vt⟩
  have c : ((T.erase u).erase v).card=1 := by
    rw [card_erase_of_mem ve,card_erase_of_mem ut]; change (weightValues B).card-1-1=1
    omega
  obtain ⟨w,only⟩:=card_eq_one.mp c
  have mw : w∈(T.erase u).erase v := by rw [only];simp
  obtain ⟨wv,hw⟩:=mem_erase.mp mw
  obtain ⟨wu,wt⟩:=mem_erase.mp hw
  obtain ⟨j,fj,ej⟩:=mem_image.mp wt
  have ws:=mem_fracs.mp fj
  have wp : 0<w := ej ▸ lt_of_le_of_ne (P.hb j) ws.1.symm
  have wb : w<1 := ej ▸ lt_of_le_of_ne (P.toNormalized.ub j) ws.2
  refine ⟨w,⟨P.positive,P.below,wp,wb,wu,wv,irr⟩,wt,?_⟩
  intro x hx
  by_cases a : x=u
  · exact Or.inl a
  by_cases b : x=v
  · exact Or.inr (Or.inl b)
  have keep : x∈(T.erase u).erase v:=mem_erase.mpr ⟨b,mem_erase.mpr ⟨a,hx⟩⟩
  exact Or.inr (Or.inr (mem_singleton.mp (only ▸ keep)))

theorem three_counts {ι : Type*} [DecidableEq ι] (S : Finset ι) (f : ι→ℝ) (u v w : ℝ)
    (all : ∀ j∈S, f j=u ∨ f j=v ∨ f j=w) :
    ∃ i j k : ℕ, i+j+k=S.card ∧ (∑ x∈S,f x)=(i:ℝ)*u+(j:ℝ)*v+(k:ℝ)*w := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨0,0,0,by simp,by simp⟩
  | @insert x S hx ih =>
    obtain ⟨i,j,k,card,eq⟩:=ih (fun y hy=>all y (mem_insert_of_mem hy))
    have cases:=all x (mem_insert_self _ _)
    rw [card_insert_of_not_mem hx,sum_insert hx]
    rcases cases with eu|ev|ew
    · exact ⟨i+1,j,k,by omega,by rw [eu,eq];push_cast;ring⟩
    · exact ⟨i,j+1,k,by omega,by rw [ev,eq];push_cast;ring⟩
    · exact ⟨i,j,k+1,by omega,by rw [ew,eq];push_cast;ring⟩

theorem true_row_counts {A B : Poly} {t} (P : Single A B t) {u v w z : ℝ}
    (az : z∈weightValues B) (all : ∀ x∈weightValues B,x=u ∨ x=v ∨ x=w) :
    ∃ i j k : ℕ, i+j+k≤(units A).card ∧
      A.coeff t*z+(i:ℝ)*u+(j:ℝ)*v+(k:ℝ)*w=1 := by
  classical
  obtain ⟨n,fn,en⟩:=mem_image.mp az
  let S:=fiber (units A) (fracs B) (t+n)
  obtain ⟨i,j,k,size,total⟩:=three_counts S B.coeff u v w
    (fun j hj=>all _ (mem_image_of_mem _ (mem_fiber.mp hj).1))
  have subset : S.image (fun j=>t+n-j)⊆units A := by
    intro a h; obtain ⟨j,hj,rfl⟩:=mem_image.mp h
    exact (mem_filter.mp hj).2.2
  have inj : Set.InjOn (fun j=>t+n-j) S := by
    intro a ha b hb eq
    have a' := (mem_filter.mp ha).2.1
    have b' := (mem_filter.mp hb).2.1
    change t+n-a=t+n-b at eq
    omega
  have cap:=card_le_card subset
  rw [card_image_iff.mpr inj] at cap
  have row:=P.equation (mem_support_iff.mpr (mem_fracs.mp fn).1)
  change (∑ z∈S,B.coeff z)+A.coeff t*B.coeff n=1 at row
  rw [en,total] at row
  exact ⟨i,j,k,size ▸ cap,by linarith only [row]⟩

end Green28R18
