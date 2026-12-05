import TwoDigits
import TouchingWindow

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R08

namespace Green28R13
variable {A B : Poly} {g a u z : Nat}

/-- The widths refer to a support cover. Positions inside it may be empty. -/
structure Ends (A B : Poly) (g a u z : Nat) : Prop where
  frame : BandFrame A B g 5 (g+a)
  size : 6≤g
  widths : a+u+z=5
  band : ∀ j, B.coeff j≠0 → j≤u ∨ g+u≤j

theorem Ends.degree (e : Ends A B g a u z) : B.natDegree=g+u+z := by
  have := e.frame.db
  have := e.widths
  omega

theorem Ends.norm (e : Ends A B g a u z) : Normalized A B :=
  ⟨e.frame.ma,e.frame.mb,e.frame.ha,e.frame.hb,e.frame.bf,e.frame.a0,e.frame.b0⟩

theorem Ends.flip (e : Ends A B g a u z) : Ends A.reverse B.reverse g a z u :=
  ⟨e.frame.reflected,e.size,by have := e.widths; omega,reverse_cover e.degree e.band⟩

theorem Ends.top (e : Ends A B g a u z) : B.coeff (g+u+z)=1 := e.degree ▸ e.frame.bt

def rect (A B : Poly) (p u : Nat) := cut A (·≤p)*cut B (·≤u)

theorem rect_bits (e : Ends A B g a u z)
    (contact : ∀ n, g+u≤n → n≤g+a+u → Bit ((rect A B (g+a) u).coeff n)) :
    Binary (rect A B (g+a) u) := by
  intro n
  by_cases within : n≤g+a+u
  · by_cases low : n<g+u
    · have eq := retained_coefficient A B (·≤g+a) (·≤u) n (by
        intro i j ij ai bj
        have al := first_A_band e.frame i ai
        have bl := e.band j bj
        have := e.size
        have := e.widths
        constructor <;> omega)
      exact eq ▸ e.frame.bf n
    · exact contact n (by omega) within
  · apply Or.inl
    apply coeff_eq_zero_of_natDegree_lt
    exact lt_of_le_of_lt (natDegree_mul_le.trans (Nat.add_le_add (prefix_deg A _) (prefix_deg B _))) (by omega)

theorem rect_nonneg (e : Ends A B g a u z) (n : Nat) : 0≤(rect A B (g+a) u).coeff n := by
  unfold rect
  rw [coeff_mul]
  exact Finset.sum_nonneg (fun ij _ => mul_nonneg (cut_nn _ _ e.frame.ha ij.1) (cut_nn _ _ e.frame.hb ij.2))

theorem rect_zero_unit (e : Ends A B g a u z) :
    (rect A B (g+a) u).coeff (g+u+z)=0 :=
  (Green28R12.window_unit_contact e.norm _ (g+a) u (by have := e.size; omega) e.top).2

theorem rect_low (e : Ends A B g a u z) (small : u≤4) (bits : Binary (rect A B (g+a) u)) :
    Binary (cut B (·≤u)) := by
  obtain ⟨ma,mb⟩ := monic_prefix_factors _ _ _ _ e.frame.ha e.frame.hb e.frame.a0 e.frame.b0
    e.frame.ua e.frame.ub bits
  exact quartic_factor ⟨ma,mb,cut_nn _ _ e.frame.ha,cut_nn _ _ e.frame.hb,bits,
    by simp [e.frame.a0],by simp [e.frame.b0]⟩ ((prefix_deg B u).trans small)

theorem rect_edge (e : Ends A B g a u z) (bits : Binary (rect A B (g+a) u)) : Bit (B.coeff u) := by
  by_cases nz : B.coeff u=0
  · exact Or.inl nz
  obtain ⟨_,mb⟩ := monic_prefix_factors _ _ _ _ e.frame.ha e.frame.hb e.frame.a0 e.frame.b0
    e.frame.ua e.frame.ub bits
  have ne : (cut B (·≤u)).coeff u≠0 := by simpa using nz
  have deg := Nat.le_antisymm (prefix_deg B u) (le_natDegree_of_ne_zero ne)
  exact Or.inr (by simpa only [deg,coeff_cut,if_pos (Nat.le_refl u)] using mb.coeff_natDegree)

theorem linear_high (e : Ends A B g a u z) (hz : z≤1) :
    ∀ j, j≤z → Bit (B.reverse.coeff j) :=
  linear_prefix_bits e.flip.frame e.flip.degree (by have := e.widths; have := e.size; omega) hz e.flip.band

theorem join_ends (e : Ends A B g a u z) (low : Binary (cut B (·≤u)))
    (high : ∀ j, j≤z → Bit (B.reverse.coeff j)) : Binary B := by
  apply join_binary_ends e.degree e.band (fun j hj => by simpa only [coeff_cut,if_pos hj] using low j)
  intro j
  by_cases keep : j≤z
  · simpa only [coeff_cut,if_pos keep] using high j keep
  · exact Or.inl (by simp [keep])

/-- A finite list of possible pairs on one full antidiagonal gives its exact coefficient. -/
theorem coeff_on (A B : Poly) (n : Nat) (S : Finset (Nat×Nat))
    (sound : ∀ ij∈S, ij.1+ij.2=n)
    (complete : ∀ i j, i+j=n → A.coeff i≠0 → B.coeff j≠0 → (i,j)∈S) :
    (A*B).coeff n = ∑ ij ∈ S, A.coeff ij.1*B.coeff ij.2 := by
  rw [coeff_mul]
  symm
  apply Finset.sum_subset
  · intro ij mem
    exact Finset.mem_antidiagonal.mpr (sound ij mem)
  · rintro ⟨i,j⟩ mem absent
    have eq := Finset.mem_antidiagonal.mp mem
    by_cases ai : A.coeff i=0
    · simp [ai]
    · have bj : B.coeff j=0 := by by_contra nb; exact absent (complete i j eq ai nb)
      simp [bj]

end Green28R13
