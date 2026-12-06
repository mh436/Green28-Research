import Coordinates19

noncomputable section
open Finset
namespace Green28R20

def pred (D E : Finset ℤ) (y : ℤ) := E.filter (fun x=>y-x∈D)
def succ (D E : Finset ℤ) (x : ℤ) := E.filter (fun y=>y-x∈D)
def successorSteps (D E : Finset ℤ) (x : ℤ) := (succ D E x).image (·-x)
def corner (x : ℤ) (S : Finset ℤ) := x+∑ d∈S,d
def top (D E : Finset ℤ) (x : ℤ) := corner x (successorSteps D E x)
def faces (b : ℤ) (S : Finset ℤ) := S.image (b-·)

theorem step_iff {D E x d} : d∈successorSteps D E x ↔ d∈D ∧ x+d∈E := by
  change d∈(succ D E x).image (·-x) ↔ _
  rw [mem_image]
  constructor
  · rintro ⟨y,hy,eq⟩
    obtain ⟨m,n⟩:=mem_filter.mp hy
    exact ⟨eq ▸ n,by rwa [show x+d=y by omega]⟩
  · rintro ⟨m,n⟩
    exact ⟨x+d,mem_filter.mpr ⟨n,by simpa using m⟩,by omega⟩

theorem steps_card (D E x) : (successorSteps D E x).card=(succ D E x).card :=
  card_image_of_injective _ (fun i j e=>by change i-x=j-x at e;omega)

theorem faces_card (b S) : (faces b S).card=S.card :=
  card_image_of_injective _ (fun i j e=>by change b-i=b-j at e;omega)

theorem erase_corner {x : ℤ} {S : Finset ℤ} {d} (hd : d∈S) :
    corner x (S.erase d)=corner x S-d := by
  have eq:=sum_erase_add S (fun j=>j) hd
  change (∑ j∈S.erase d,j)+d=∑ j∈S,j at eq
  unfold corner
  omega

variable {D E : Finset ℤ} {L : ℕ}

theorem cube_corner (inside : ∀ y,2≤(pred D E y).card → y∈E) {x} (hx : x∈E)
    (S : Finset ℤ) (sub : S⊆successorSteps D E x) : corner x S∈E := by
  induction' S using Finset.strongInduction with S IH
  by_cases small : S.card≤1
  · by_cases empty : S=∅
    · simpa [empty,corner] using hx
    · have nz:=card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr empty)
      obtain ⟨d,rfl⟩:=card_eq_one.mp (show S.card=1 by omega)
      simpa [corner] using (step_iff.mp (sub (mem_singleton_self d))).2
  · apply inside
    have count:=card_le_card_of_injOn (fun d=>corner x S-d) (t:=pred D E (corner x S))
      (s:=S) (fun d hd=>mem_filter.mpr ⟨by
        change corner x S-d∈E
        rw [←erase_corner hd]
        exact IH _ (erase_ssubset hd) (fun j hj=>sub (mem_of_mem_erase hj)),
        by simpa using (step_iff.mp (sub hd)).1⟩) (fun _ _ _ _ eq=>by dsimp at eq;omega)
    omega

theorem cube_faces (inside : ∀ y,2≤(pred D E y).card → y∈E) {x} (hx : x∈E)
    {S} (sub : S⊆successorSteps D E x) : faces (corner x S) S⊆pred D E (corner x S) := by
  intro j hj
  obtain ⟨d,hd,rfl⟩:=mem_image.mp hj
  apply mem_filter.mpr
  constructor
  · rw [←erase_corner hd]
    exact cube_corner inside hx _ (fun a h=>sub (mem_of_mem_erase h))
  · simpa using (step_iff.mp (sub hd)).1

theorem cube_corner_count (inside : ∀ y,2≤(pred D E y).card → y∈E) {x} (hx : x∈E)
    {S} (sub : S⊆successorSteps D E x) : S.card≤(pred D E (corner x S)).card := by
  rw [←faces_card (corner x S) S]
  exact card_le_card (cube_faces inside hx sub)

theorem cube_out_bound (cap : ∀ y,(pred D E y).card≤L)
    (inside : ∀ y,2≤(pred D E y).card→y∈E) {x} (hx : x∈E) :
    (succ D E x).card≤L := by
  rw [←steps_card]
  exact (cube_corner_count inside hx (Subset.rfl)).trans (cap _)

theorem full_pred (cap : ∀ y,(pred D E y).card≤L)
    (inside : ∀ y,2≤(pred D E y).card→y∈E) {x} (hx : x∈E)
    (full : (succ D E x).card=L) : faces (top D E x) (successorSteps D E x)=pred D E (top D E x) := by
  apply eq_of_subset_of_card_le (cube_faces inside hx (Subset.rfl))
  rw [faces_card,steps_card,full]
  exact cap _

theorem full_top_inj (cap : ∀ y,(pred D E y).card≤L)
    (inside : ∀ y,2≤(pred D E y).card→y∈E) {x y} (hx : x∈E) (hy : y∈E)
    (fx : (succ D E x).card=L) (fy : (succ D E y).card=L) (eq : top D E x=top D E y) : x=y := by
  have a:=full_pred cap inside hx fx
  have b:=full_pred cap inside hy fy
  rw [eq] at a
  have same : successorSteps D E x=successorSteps D E y:=
    image_injective (f:=(top D E y-·)) (fun _ _ e=>by dsimp at e;omega) (a.trans b.symm)
  unfold top corner at eq
  rw [same] at eq
  omega

theorem face_depth (inside : ∀ y,2≤(pred D E y).card→y∈E) {x} (hx : x∈E) {j}
    (hj : j∈faces (top D E x) (successorSteps D E x)) : (succ D E x).card-1≤(pred D E j).card := by
  obtain ⟨d,hd,rfl⟩:=mem_image.mp hj
  change _≤(pred D E (corner x (successorSteps D E x)-d)).card
  rw [←erase_corner hd,←steps_card,←card_erase_of_mem hd]
  exact cube_corner_count inside hx (erase_subset _ _)
end Green28R20
