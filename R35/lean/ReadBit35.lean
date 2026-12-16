import Tags35

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 FiniteDimensional
namespace Green28R35

variable {A B U V : Poly} {p t h k : ℕ} {a : ℝ} {φ : Form}

theorem labelRat (a : ℝ) (h : ℕ) (φ : Form) (k : ℕ) (q : ℚ) :
    label a h φ k (q:ℝ) = (q:ℝ)*label a h φ k 1 := by
  have e : a^(h-k)*(q:ℝ) = q • (a^(h-k)) := by rw [Rat.smul_def,mul_comm]
  simp only [label,e,map_smul,smul_eq_mul,Rat.cast_mul,mul_one]

theorem bitAt (H : Normalized A B) (L : Line A U V p)
    (dim : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ) {j : ℕ}
    (vanish : ∀ k, 0<k → k≤h → (track B (A.coeff p) h φ k).coeff j = 0) :
    B.coeff j=(track B (A.coeff p) h φ 0).coeff j ∧ (B.coeff j=0 ∨ B.coeff j=1) := by
  let r := φ (A.coeff p^h * B.coeff j)
  have val : (track B (A.coeff p) h φ 0).coeff j = (r:ℝ) := rfl
  have member : B.coeff j - (r:ℝ) ∈ coeffField A := by
    apply (coeffField A).sub_mem
    · rw [common_field H.ma H.mb H.bits];exact coeff_in_field _ _
    exact (coeffField A).algebraMap_mem r
  have e : B.coeff j = (r:ℝ) := by
    apply sub_eq_zero.mp
    apply detect H L dim top member
    intro i le
    have g : label (A.coeff p) h φ (h-i) (B.coeff j-(r:ℝ))=0 := by
      have sub : ∀ k, label (A.coeff p) h φ k (B.coeff j-(r:ℝ)) =
          label (A.coeff p) h φ k (B.coeff j) - label (A.coeff p) h φ k (r:ℝ) := by
        intro k; simp only [label,mul_sub,map_sub,Rat.cast_sub]
      rw [sub,labelRat,←readTrack]
      rcases le.eq_or_lt with h1|h1
      · rw [h1,tsub_self,val,startUnit top,mul_one,sub_self]
      rw [vanish _ (by omega) (by omega),labelUnit top (by omega) (by omega),mul_zero,sub_zero]
    unfold label at g
    rw [show h-(h-i)=i by omega] at g
    exact_mod_cast g
  exact ⟨e.trans val.symm,integerBit (factor_integral H.mb H.ma (by rw [mul_comm];exact H.bits) j)
    ⟨r,e⟩ (H.hb j) (H.ub j)⟩

theorem earlyBit (H : Normalized A B) (L : Ends A U V p t)
    (dim : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ)
    {j : ℕ} (lt : j<p) :
    B.coeff j=(track B (A.coeff p) h φ 0).coeff j ∧ (B.coeff j=0 ∨ B.coeff j=1) := by
  apply bitAt H L.toLine dim top
  intro k hk le
  exact (rays H L top le).low j (lt_of_lt_of_le lt (by simpa using Nat.mul_le_mul_right p (show 1≤k from hk)))

end Green28R35
