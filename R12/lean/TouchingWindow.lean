import WideEnd
import BandPacking
import Batteries.Tactic.OpenPrivate

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R08

namespace Green28R12
open private reverse_member reverse_unit_invol from BandPacking

variable {A B : Poly} {g h p s q sr r : Nat}

/-- The whole original window, including its last coefficient, equals the complete
product of the low pieces. A wide q suffices without any central-support condition. -/
theorem front_window_exact (c : BandFrame A B g h p) (f : BandGeometry A B g h p s q)
    (v : BandGeometry A.reverse B.reverse g h p sr r) (edgeA : h<p+r)
    (edgeB : h<q ∨ (p+r<g ∧ ∀ j, B.coeff j≠0 → j≤q ∨ B.natDegree-j≤r)) :
    cut (A*B) (·≤g+h)=cut A (·≤p)*cut B (·≤q) := by
  have da := c.da
  have db := c.db
  have sq := v.sq
  have bud := f.budget
  have revbud := v.budget
  apply cut_mul
  intro i j ai bj
  constructor
  · intro inside
    constructor
    · by_contra! far
      have rev := v.aBand _ (reverse_member A ai)
      have im := le_natDegree_of_ne_zero ai
      omega
    · by_contra! far
      have first := f.bBand j bj
      rcases edgeB with wide | ⟨strict,ends⟩
      · omega
      · have narrow := ends j bj
        omega
  · rintro ⟨lo,hi⟩
    omega

/-- The reverse orientation requires its own strict inequalities and its own
end-band test. It retains the original fixed-width last coefficient. -/
theorem reflected_window_exact (c : BandFrame A B g h p) (f : BandGeometry A B g h p s q)
    (v : BandGeometry A.reverse B.reverse g h p sr r) (edgeA : h<p+q)
    (edgeB : h<r ∨ (p+q<g ∧ ∀ j, B.reverse.coeff j≠0 → j≤r ∨ B.reverse.natDegree-j≤q)) :
    cut (A.reverse*B.reverse) (·≤g+h)=cut A.reverse (·≤p)*cut B.reverse (·≤r) := by
  have back : BandGeometry A.reverse.reverse B.reverse.reverse g h p s q := by
    rwa [reverse_unit_invol A c.a0,reverse_unit_invol B c.b0]
  exact front_window_exact c.reflected v back edgeA edgeB

/-- An occupied unit on the excluded B edge changes the last coefficient
of the window, even when every coefficient of the full product is binary. -/
theorem window_unit_contact (c : Green28R06.Normalized A B) (n p q : Nat)
    (outside : q<n) (unit : B.coeff n=1) :
    (cut (A*B) (·≤n)).coeff n=1 ∧ (cut A (·≤p)*cut B (·≤q)).coeff n=0 := by
  have only (i j : Nat) (eq : i+j=0+n) (ai : A.coeff i≠0) (bj : B.coeff j≠0) : i=0 :=
    unit_pair_unique A B c.ha c.hb c.bits 0 n i j c.a0 unit ai bj eq
  have full := coeff_single_pair A B 0 n only
  constructor
  · simpa only [coeff_cut,if_pos (Nat.le_refl n),Nat.zero_add,c.a0,unit,one_mul] using full
  · rw [coeff_mul]
    apply Finset.sum_eq_zero
    rintro ⟨i,j⟩ pair
    have eq := Finset.mem_antidiagonal.mp pair
    by_cases keep : j≤q
    · by_cases ai : A.coeff i=0
      · by_cases lo : i≤p <;> simp [lo,ai]
      · have bj : B.coeff j=0 := by
          by_contra nz
          have idx := only i j (by omega) ai nz
          omega
        simp [keep,bj]
    · simp [keep]

end Green28R12
