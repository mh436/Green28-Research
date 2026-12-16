import Recover36
import Positive36

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {A B g U V S P : Poly} {h p t d : ℕ} {φ : Form}

theorem Split.leading (s : Split A B U V p t h d φ g P S) (H : Normalized A B)
    (L : Ends A U V p t) :
    IntegerPoly g ∧ g.Monic ∧ P.Monic ∧ S.Monic ∧ V.leadingCoeff=1 ∧
      A.coeff p=A.coeff (A.natDegree-t) := by
  have div : g ∣ A*B := dvd_mul_of_dvd_left ⟨_,s.factorA L⟩ _
  have c0 : (A*B).coeff 0=1 := by rw [mul_coeff_zero,H.a0,H.b0,one_mul]
  have pos := leadPositive H.bits (H.ma.mul H.mb) c0 div s.g0
  have gi := integralDivisor H div s.g0 s.gr
  have lead := L.mon.leadingCoeff
  rw [s.ug,leadingCoeff_mul] at lead
  have mne : P.natDegree ≠ p := by have := s.dp; have := L.later; omega
  obtain ⟨z,ez⟩ := gi g.natDegree
  obtain ⟨w,ew⟩ := s.intPart H L mne
  change g.leadingCoeff=(z:ℝ) at ez
  change P.leadingCoeff=(w:ℝ) at ew
  rw [ez,ew] at lead
  rw [ez] at pos
  norm_cast at lead pos
  have posw : 0<w := by
    by_contra! neg
    have := mul_nonpos_of_nonneg_of_nonpos pos.le neg
    omega
  have le := le_mul_of_one_le_right pos.le (show 1≤w by omega)
  have mg : g.leadingCoeff=1 := by rw [ez,show z=1 by omega,Int.cast_one]
  have mp : P.leadingCoeff=1 := by simpa only [s.ug,leadingCoeff_mul,mg,one_mul] using L.mon.leadingCoeff
  have vl := s.gl.symm.trans mg
  have ms : S.leadingCoeff=1 := by rw [s.sl,vl,one_pow]
  exact ⟨gi,mg,mp,ms,vl,(signs H L).1.mp vl⟩

theorem Split.integer (s : Split A B U V p t h d φ g P S) (H : Normalized A B)
    (L : Ends A U V p t) (degree : finrank ℚ (coeffField A)=h+1) (top : Top (A.coeff p) h φ) :
    IntegerPoly S := integralDivisor H (dvd_mul_of_dvd_right (s.factorB H L degree top) _) s.s0 s.sr

end Green28R36
