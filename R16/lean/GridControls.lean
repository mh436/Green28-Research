import GridBounds

noncomputable section
open Polynomial Green28

namespace Green28R16

/-- The two certified classes can be specified by index membership alone, at arbitrary exponents. -/
theorem forward_classes {s} (G : Grid 5 6 s)
    (u : G.a 2≠1) (v : G.b 2≠1)
    (e1 : G.x 0+G.y 1=G.x 1+G.y 0) (e2 : G.x 2+G.y 1=G.x 1+G.y 2)
    (lo : ∀ i j, i<5 → j<6 → G.x i+G.y j=G.x 1+G.y 0 → i=1 ∨ i=0)
    (hi : ∀ i j, i<5 → j<6 → G.x i+G.y j=G.x 1+G.y 2 → i=1 ∨ i=2) : False :=
  G.two (i:=1) (j:=1) (k:=0) (l:=0) (u:=2) (v:=2)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    G.aZero G.bZero u v (by decide) (by decide) e1 e2 lo hi

theorem reversed_classes {s} (G : Grid 5 6 s)
    (u : G.a 3≠1) (v : G.b 4≠1)
    (e1 : G.x 4+G.y 2=G.x 1+G.y 5) (e2 : G.x 3+G.y 2=G.x 1+G.y 4)
    (lo : ∀ i j, i<5 → j<6 → G.x i+G.y j=G.x 1+G.y 5 → i=1 ∨ i=4)
    (hi : ∀ i j, i<5 → j<6 → G.x i+G.y j=G.x 1+G.y 4 → i=1 ∨ i=3) : False :=
  G.two (i:=1) (j:=2) (k:=4) (l:=5) (u:=3) (v:=4)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    G.aLast G.bLast u v (by decide) (by decide) e1 e2 lo hi

/-- A swapped pair of adjacent classes passes row and column order but violates additivity. -/
theorem swapped_impossible (T : Nat→Nat) (h : StrictMono T)
    (e : T 1+T 5=T 9) (f : T 1+T 4=T 10) : False := by
  have := h (show 4<5 by decide)
  have := h (show 9<10 by decide)
  omega

/-- An infinite family of genuine 16-class models, including an arbitrary translation. -/
theorem four_by_four_control (M t : Nat) (hm : 7≤M) :
    ((({0,1,4,6} : Finset Nat) ×ˢ ({0,M,2*M+1,3*M+4} : Finset Nat)).image
      (fun z => t+z.1+z.2)).card=16 := by
  classical
  have hu : M≠0 := by omega
  have h₁ : 0≠2*M+1 := by omega
  have h₂ : 0≠3*M+4 := by omega
  have h₃ : M≠2*M+1 := by omega
  have h₄ : M≠3*M+4 := by omega
  have h₅ : 2*M+1≠3*M+4 := by omega
  rw [Finset.card_image_iff.mpr _ ,Finset.card_product]
  · simp [hu.symm,h₁,h₂,h₃,h₄,h₅]
  · intro a ha b hb eq
    rcases a with ⟨i,j⟩
    rcases b with ⟨k,l⟩
    simp only [Finset.coe_product,Set.mem_prod,Finset.mem_coe,Finset.mem_insert,
      Finset.mem_singleton] at ha hb
    obtain ⟨a,b⟩ := ha
    obtain ⟨c,d⟩ := hb
    change t+i+j=t+k+l at eq
    apply Prod.ext <;> dsimp <;> omega

/-- First sector, even with no cap on the sumset. -/
theorem three_by_three {s} (G : Grid 3 3 s) : False := by
  have hi : G.a 1≠1 := by
    obtain ⟨i,h,b⟩ := G.aFrac
    have z := G.aZero
    have t : G.a 2=1 := G.aLast
    rcases (show i=0 ∨ i=1 ∨ i=2 by omega) with h|h|h <;> subst i <;> simp_all
  obtain ⟨k,l,hk,hl,k1,e⟩ := G.mate (i:=1) (j:=1) (by decide) (by decide) (Or.inl hi)
  have xx := G.xStrict (show 1<2 by decide) (show 2<3 by decide)
  have yy := G.yStrict (show 1<2 by decide) (show 2<3 by decide)
  have ux : G.a 2=1 := G.aLast
  have uy : G.b 2=1 := G.bLast
  have end00 := G.unique (i:=0) (j:=0) (k:=1) (l:=1) (by decide) (by decide)
    (by decide) (by decide) G.aZero G.bZero
  have end02 := G.unique (i:=0) (j:=2) (k:=1) (l:=1) (by decide) (by decide)
    (by decide) (by decide) G.aZero uy
  have end20 := G.unique (i:=2) (j:=0) (k:=1) (l:=1) (by decide) (by decide)
    (by decide) (by decide) ux G.bZero
  have x0 := G.xZero
  have y0 := G.yZero
  have x1 := G.xStrict (show 0<1 by decide) (show 1<3 by decide)
  have y1 := G.yStrict (show 0<1 by decide) (show 1<3 by decide)
  have no02 : G.x 1+G.y 1≠G.x 0+G.y 2 := fun h=>Nat.noConfusion (end02 h).1
  have no20 : G.x 1+G.y 1≠G.x 2+G.y 0 := fun h=>Nat.noConfusion (end20 h).2
  rcases (show k=0 ∨ k=2 by omega) with h|h <;> subst k <;>
    rcases (show l=0 ∨ l=1 ∨ l=2 by omega) with h|h|h <;> subst l <;> omega

end Green28R16
