import ContactSamples

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R08 Green28R13 Green28R13.Examples
namespace Green28R14.Samples
open private occupied_pair from CrossingFamily

def edgeValues (A B : Poly) (p q n : Nat) (full rectangle : ℝ) : Prop :=
  (cut (A*B) (·≤n)).coeff n=full ∧ (pref A p*pref B q).coeff n=rectangle

private theorem frame_norm {A B : Poly} {g p : Nat} (c : BandFrame A B g 5 p) : Normalized A B :=
  ⟨c.ma,c.mb,c.ha,c.hb,c.bf,c.a0,c.b0⟩

theorem long_window_changed {g : Nat} (hg : 13≤g) :
    edgeValues (ofSet (longA g)) (ofSet (longB g)) 5 (g-1) (g+5) 1 0 := by
  have c := (sample_long hg).realize.1
  have edge : (ofSet (longA g)).coeff (g+5)=1 := by simp [ofSet_coeff,longA]
  have pair := Green28R12.window_unit_contact (swap_normalized (frame_norm c)) (g+5) (g-1) 5 (by omega) edge
  simpa only [edgeValues,pref,mul_comm] using pair

/-- The original windows can both carry the extra final one in the same
actual crossing. The two short factors in the forward and reflected
rectangles have their respective actual covers. -/
theorem both_windows_changed {g : Nat} (hg : 18≤g) :
    let A := ofSet (doubleA g)
    let B := ofSet (doubleB g)
    edgeValues A B (g-5) 5 (g+5) 1 0 ∧ edgeValues A.reverse B.reverse (g-5) 5 (g+5) 1 0 := by
  have c := (sample_double hg).realize.1
  have edge : (ofSet (doubleB g)).coeff (g+5)=1 := by simp [ofSet_coeff,doubleB]
  have db := c.db
  have opposite : (ofSet (doubleB g)).reverse.coeff (g+5)=1 := by
    rw [coeff_reverse,revAt_le (by omega : g+5≤(ofSet (doubleB g)).natDegree),
      show (ofSet (doubleB g)).natDegree-(g+5)=5 by omega]
    simp [ofSet_coeff,doubleB]
  exact ⟨Green28R12.window_unit_contact (frame_norm c) _ _ _ (by omega) edge,
    Green28R12.window_unit_contact (frame_norm c.reflected) _ _ _ (by omega) opposite⟩

theorem empty_window_agrees {g : Nat} (hg : 7≤g) :
    edgeValues (ofSet (emptyA g)) (ofSet (emptyB g)) (g-1) 5 (g+5) 0 0 := by
  let A := ofSet (emptyA g)
  let B := ofSet (emptyB g)
  have c := (sample_empty hg).realize.1
  have zero : (A*B).coeff (g+5)=0 := by
    by_contra nz
    obtain ⟨i,hi,j,hj,eq⟩ := occupied_pair (emptyA g) (emptyB g) _ nz
    simp only [emptyA,emptyB,Finset.mem_insert,Finset.mem_singleton] at hi hj
    omega
  change (cut (A*B) (·≤g+5)).coeff (g+5)=0 ∧ (pref A (g-1)*pref B 5).coeff (g+5)=0
  refine ⟨by simpa only [coeff_cut,if_pos (Nat.le_refl _)] using zero,?_⟩
  exact le_antisymm ((clipped_coefficient_le _ _ _ _ c.ha c.hb _).trans zero.le)
    (product_nn _ _ (cut_nn _ _ c.ha) (cut_nn _ _ c.hb) _)

end Green28R14.Samples
