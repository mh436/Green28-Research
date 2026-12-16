import Turn35
import Gap35
import Slope35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {A B U V : Poly} {p t h : ℕ} {φ : Form}

theorem strictDegree (H : Normalized A B) (L : Ends A U V p t)
    (dim : finrank ℚ (coeffSpan A)=2)
    (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ) :
    h*(p+t)<B.natDegree := by
  have large := degree_three H.ma H.mb H.ha H.hb H.bits dim
  have hm : 2≤h := by omega
  rcases lt_or_gt_of_ne (differentEnds H L top (by omega)) with pt|tp
  · have R := reverseNorm H
    have dr : finrank ℚ (coeffSpan A.reverse)=2 := by rwa [revSpan]
    have er : finrank ℚ (coeffField A.reverse)=h+1 := by
      rw [right_rank R.ma R.mb R.bits dr,revSpan,←right_rank H.ma H.mb H.bits dim]
      exact degree
    obtain ⟨Y,Z,i,M⟩ := affine_line R.ma R.a0 dr
    have L' := getEnds R M
    obtain ⟨ψ,top'⟩ := makeTop R M er
    have e := (L'.boundary R).unique (revBoundary H (L.boundary H))
    have gap := strictOriented R L' er top' hm (by rw [e.2,e.1]; exact pt)
    rwa [e.1,e.2,revDegree _ H.b0,Nat.add_comm t p] at gap
  exact strictOriented H L degree top hm tp

end Green28R35
