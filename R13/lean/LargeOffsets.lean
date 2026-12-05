import EndArithmetic

noncomputable section
open Polynomial Green28 Green28R03 Green28R04 Green28R06 Green28R08

namespace Green28R13
variable {A B : Poly} {g a u z : Nat}

private theorem no_second_residual (e : Ends A B g 3 u z) : ¬FractionalSecond B := by
  rintro ⟨b1,pos,strict,shape⟩
  have hg := e.size
  have db : B.natDegree=g+2 := by have := e.degree; have := e.widths; omega
  have ab := kill_pair e.norm e.frame.bt (by omega : 0<B.natDegree)
    (by omega : B.natDegree+0=B.natDegree) (e.frame.b0 ▸ one_ne_zero)
  have eq := coeff_single_pair A B 2 B.natDegree (by
    intro i j ij ai bj
    have al := first_A_band e.frame i ai
    have bl := shape j bj
    have avoid : i≠B.natDegree := fun t => ai (t ▸ ab)
    omega)
  have bit : Bit (A.coeff 2) := by simpa only [eq,e.frame.bt,mul_one] using e.frame.bf (2+B.natDegree)
  have small := second_sum e.norm
  rw [b1,mul_zero,add_zero] at small
  exact frac_nonbit ⟨pos,strict⟩ (subtract_bit (e.frame.hb _) bit small)

/-- Total end width at most two; both orientations of the residual are excluded. -/
theorem large_offsets (e : Ends A B g a u z) (large : 3≤a) : Binary B := by
  have w := e.widths
  have d := e.degree
  have band (j : Nat) (nz : B.coeff j≠0) : j≤u ∨ B.natDegree≤j+z := by
    have := e.band j nz
    omega
  by_cases thin : 4≤a
  · exact thin_ends_binary A B e.frame.ma e.frame.mb e.frame.ha e.frame.hb e.frame.bf e.frame.a0 e.frame.b0
      u z (by omega) band
  have eq : a=3 := by omega
  subst a
  obtain bits | bad | bad := thin_two_dichotomy A B e.frame.ma e.frame.mb e.frame.ha e.frame.hb
    e.frame.bf e.frame.a0 e.frame.b0 u z (by omega) band
  · exact bits
  · exact (no_second_residual e bad).elim
  · exact (no_second_residual e.flip bad).elim

end Green28R13
