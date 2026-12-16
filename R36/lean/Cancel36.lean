import Main35
import Mathlib.RingTheory.Coprime.Lemmas

noncomputable section
open Polynomial Finset Green28 Green28R03 Green28R04 Green28R06 Green28R16 Green28R17
open Green28R21 Green28R27 Green28R29 Green28R30 Green28R32 Green28R35 FiniteDimensional
namespace Green28R36

variable {g U S R : Poly} {h : ℕ}

theorem cancelSmall (ng : g≠0) (ns : S≠0) (low : S.natDegree<h)
    (eq : g^h*R=U^h*S) : g ∣ U := by
  classical
  let q := EuclideanDomain.gcd g U
  obtain ⟨r,gr⟩ : q ∣ g := EuclideanDomain.gcd_dvd_left _ _
  obtain ⟨w,uw⟩ : q ∣ U := EuclideanDomain.gcd_dvd_right _ _
  have nq : q≠0 := by intro e; rw [e,zero_mul] at gr; exact ng gr
  have nr : r≠0 := by intro e; rw [e,mul_zero] at gr; exact ng gr
  have cop : IsCoprime r w := by
    obtain ⟨a,b,e⟩ : ∃ a b, q=g*a+U*b :=
      ⟨_,_,EuclideanDomain.gcd_eq_gcd_ab g U⟩
    refine ⟨a,b,mul_left_cancel₀ nq ?_⟩
    rw [gr,uw] at e
    rw [mul_one]
    exact (show q*(a*r+b*w)=q*r*a+q*w*b by ring).trans e.symm
  have rel := eq
  rw [gr,uw,mul_pow,mul_pow,mul_assoc,mul_assoc] at rel
  have dv : r^h ∣ w^h*S := ⟨R,(mul_left_cancel₀ (pow_ne_zero h nq) rel).symm⟩
  have dc : IsCoprime (r^h) (w^h) := cop.pow_left.pow_right
  have bound := natDegree_le_of_dvd (dc.dvd_of_dvd_mul_left dv) ns
  rw [natDegree_pow] at bound
  have unit : IsUnit r := by
    by_contra bad
    have pos := natDegree_pos_iff_degree_pos.mpr (degree_pos_of_ne_zero_of_nonunit nr bad)
    have le := Nat.mul_le_mul_left h (show 1≤r.natDegree from pos)
    omega
  rw [gr,uw]
  exact mul_dvd_mul_left q unit.dvd

end Green28R36
