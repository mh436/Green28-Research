import BandFrame

noncomputable section
open Polynomial Green28 Green28R03

namespace Green28R04

/-- Cluster number and within-cluster exponent for the longer factor, once a
    middle coefficient of the shorter factor at g+u is known to be positive. -/
def TightA (h p q qr u m e : ℕ) : Prop :=
  (m=0 ∧ e≤p) ∨ (m=1 ∧ p+qr≤e ∧ e+u≤h) ∨
  (m=2 ∧ h≤e+u ∧ e+q≤h) ∨ (m=3 ∧ h≤e ∧ e≤h+p)

def TightB (h p q qr m e : ℕ) : Prop :=
  (m=0 ∧ e≤q) ∨ (m=1 ∧ q≤e ∧ e+p+qr≤h) ∨ (m=2 ∧ h≤e+p+qr ∧ e+p≤h)

theorem band_full_margin (h p q qr u a b i j : ℕ) (room : p+q+qr≤h)
    (ha : TightA h p q qr u a i) (hb : TightB h p q qr b j) : i+j ≤ 2*h := by
  rcases ha with r|r|r|r <;> rcases hb with s|s|s <;> omega

set_option maxHeartbeats 4000000 in
/-- Adjacent sum clusters have margin at most h. If both end budgets are positive,
    equality forces one of two reflected endpoint configurations. -/
theorem band_adjacent_margin (h p q qr u a b c d i j v w : ℕ)
    (uq : q ≤ u) (room : u+p+qr ≤ h)
    (ai : TightA h p q qr u a i) (bj : TightB h p q qr b j)
    (cv : TightA h p q qr u c v) (dw : TightB h p q qr d w)
    (neighbor : a+b+1=c+d) :
    i+j≤v+w+h ∧
      ((0<p+q ∧ 0<p+qr ∧ i+j=v+w+h) →
       (q=0 ∧ p+qr=h ∧ u=0) ∨ (qr=0 ∧ p+q=h ∧ u=q)) := by
  rcases ai with ai|ai|ai|ai <;> rcases bj with bj|bj|bj <;>
    rcases cv with cv|cv|cv|cv <;> rcases dw with dw|dw|dw <;> omega

/-- In either endpoint configuration that could make the h-step ambiguous,
    the presumed nonzero middle coefficient is inconsistent with binary products.
    This theorem treats the orientation in which the lower B-band is constant. -/
theorem band_middle_endpoint_impossible (A B : Poly) (g h p : ℕ) (gh : h<g) (pos : 0<h) (ph : p≤h)
    (mb : B.Monic) (ha : Nonneg A) (hb : Nonneg B) (bf : Binary (A*B))
    (a0 : A.coeff 0=1) (b0 : B.coeff 0=1) (db : B.natDegree+p=2*g+h)
    (amin : A.coeff (g+h) ≠ 0) (amax : A.coeff (2*g+h) ≠ 0) (middle : B.coeff g ≠ 0)
    (aBand : ∀ i, A.coeff i ≠ 0 → i≤p ∨ i=g+h ∨ i=2*g+h ∨ 3*g+h≤i)
    (bBand : ∀ j, B.coeff j ≠ 0 → j=0 ∨ j=g ∨ 2*g≤j) : False := by
  have single := coeff_single_pair A B 0 g (by
    intro i j eq ai bj
    have u := aBand i ai
    have v := bBand j bj
    omega)
  have bit : Bit (B.coeff g) := by simpa only [single,a0,one_mul] using bf (0+g)
  have bg : B.coeff g=1 := bit.resolve_left middle
  have ea : A.coeff (g+h)=1 := by
    by_cases strict : p<h
    · have low := coeff_single_pair A B (g+h) 0 (by
        intro i j eq ai bj
        have u := aBand i ai
        have v := bBand j bj
        omega)
      have ba : Bit (A.coeff (g+h)) := by simpa only [low,b0,mul_one] using bf ((g+h)+0)
      exact ba.resolve_left amin
    · have bb : Binary B := by
        intro j
        by_cases z : B.coeff j=0
        · exact Or.inl z
        rcases bBand j z with zero|mid|high
        · exact Or.inr (zero ▸ b0)
        · exact Or.inr (mid ▸ bg)
        · have bound := le_natDegree_of_ne_zero z
          exact Or.inr ((show j=B.natDegree by omega) ▸ mb.coeff_natDegree)
      exact (binary_cofactor A B mb bb ha hb bf (g+h)).resolve_left amin
  have clash := unit_pair_unique A B ha hb bf (g+h) g (2*g+h) 0 ea bg amax
    (b0 ▸ one_ne_zero) (by omega)
  omega

end Green28R04
