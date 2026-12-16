import Demand38
import Mathlib.Algebra.Polynomial.RingDivision

noncomputable section
open Polynomial Green28 Green28R34
namespace Green28R38

variable {e : Bool} {a : ℝ} {A B : Poly}

/-- A relation entirely internal to the second polynomial. -/
theorem Frame.square (d : Frame e) :
    (d.Y-d.J)*(d.J+d.J+d.K) = mid e d.H d.K * mid e d.H d.K := by
  have ne : d.V ≠ 0 := fun h => by
    have t := d.vp
    rw [h,coeff_zero] at t
    exact zero_ne_one t
  apply mul_left_cancel₀ ne
  linear_combination d.eqR * mid e d.H d.K - d.eqQ * (d.J+d.J+d.K)

theorem Frame.mass_square (d : Frame e) :
    (d.Y.eval 1 - d.J.eval 1) * (2*d.J.eval 1+d.K.eval 1) =
      (mid e d.H d.K).eval 1 ^ 2 := by
  have eq := congrArg (fun P : ZP => P.eval 1) d.square
  simpa only [eval_mul,eval_sub,eval_add,two_mul,pow_two] using eq

theorem Frame.positive (d : Frame e) : 0 < d.K.eval 1 := by
  have h := d.k.atMost (d.p+d.p)
  rw [d.kp] at h
  omega

theorem Frame.gap (d : Frame e) :
    4*(mid e d.H d.K).eval 1 ≤ 4*d.Y.eval 1-2*d.J.eval 1+d.K.eval 1 := by
  have r : 0 < 2*d.J.eval 1+d.K.eval 1 := by
    have := d.positive
    have := d.j.mass
    omega
  apply le_of_mul_le_mul_right _ r
  nlinarith only [d.mass_square, sq_nonneg
    (2*(mid e d.H d.K).eval 1-(2*d.J.eval 1+d.K.eval 1))]

theorem no_fifth_frame (d : Frame true) : False := by
  have g := d.gap
  simp only [mid,if_true,eval_add] at g
  have := d.positive
  have := count5 d
  omega

theorem exclude05 (rel : Cubic row05 a) (c : Fits row05 a A B) : False := by
  obtain ⟨d⟩ := frame_of_fits (e:=true) (.inr ⟨rfl,rfl⟩) rel c
  exact no_fifth_frame d

end Green28R38
