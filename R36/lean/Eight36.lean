import Endpoint36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B g U V S P : Poly} {h p t d j : ℕ} {φ : Form}

/-- Contains each of the three residual words. Other positions need only lie in [0,1]. -/
def Envelope (S : Poly) : Prop :=
  ∀ i, -4≤S.coeff i ∧ S.coeff i≤6 ∧ (5≤S.coeff i → i=4) ∧ (S.coeff i≤ -3 → i=6)

theorem noEight (H : Normalized A B) (L : Ends A U V p t)
    (dim : finrank ℚ (coeffSpan A)=2) (degree : finrank ℚ (coeffField A)=h+1)
    (top : Top (A.coeff p) h φ) (eq : B.natDegree=h*(p+t)+8) (low : 8<h)
    (F : FactorData A B U V p t h 8 φ g P S) (orient : t<p) : ¬Envelope S := by
  intro box
  have high : (9:ℝ)≤h := by exact_mod_cast (show 9≤h by omega)
  have ok : Mild S h := by
    intro i
    obtain ⟨lo,hi,_⟩ := box i
    rintro (e|e) <;> linarith
  obtain ⟨same,_,e⟩ := endpointRule H L dim degree top eq low F ok orient
  have front := box p
  have back := box (p+t)
  have peak := front.2.2.1 (by linarith [back.1])
  have dip := back.2.2.2 (by linarith [front.2.1])
  have q : t=2 := by omega
  rw [coeff_reverse,F.split.ds,q,revAt_le (by decide : 2≤8),show 8-2=6 by decide,←dip] at same
  linarith

def word (u w : ℝ) (i : ℕ) : ℝ :=
  if i=4 then u else if i=6 then u-9 else if i=5 then w else
    if i=0 ∨ i=2 ∨ i=8 then 1 else 0

theorem wordBox {u w : ℝ} (hu : 5≤u ∧ u≤6) (hw : 0≤w ∧ w≤1)
    (form : ∀ i, S.coeff i=word u w i) : Envelope S := by
  intro i
  rw [form,word]
  split
  · next e => refine ⟨by linarith [hu.1],hu.2,fun _=>e,?_⟩; intro bad;linarith [hu.1]
  split
  · next e => refine ⟨by linarith [hu.1],by linarith [hu.2],?_,fun _=>e⟩; intro bad;linarith [hu.2]
  split
  · refine ⟨by linarith [hw.1],by linarith [hw.2],?_,?_⟩
    · intro bad;linarith [hw.2]
    intro bad;linarith [hw.1]
  split <;> norm_num

theorem residuals (H : Normalized A B) (L : Ends A U V p t)
    (dim : finrank ℚ (coeffSpan A)=2) (degree : finrank ℚ (coeffField A)=h+1)
    (top : Top (A.coeff p) h φ) (eq : B.natDegree=h*(p+t)+8) (low : 8<h)
    (F : FactorData A B U V p t h 8 φ g P S) (orient : t<p) :
    ¬ ((∀ i, S.coeff i=word 5 0 i) ∨ (∀ i, S.coeff i=word 5 1 i) ∨ (∀ i, S.coeff i=word 6 0 i)) := by
  intro cases
  apply noEight H L dim degree top eq low F orient
  rcases cases with e|e|e
  · exact wordBox (by norm_num) (by norm_num) e
  · exact wordBox (by norm_num) (by norm_num) e
  exact wordBox (by norm_num) (by norm_num) e

end Green28R36
